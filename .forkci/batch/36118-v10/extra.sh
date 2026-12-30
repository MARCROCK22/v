#!/usr/bin/env bash
# 36118 v10 = v9 + the names of the interface tables as they are + the lock of the late id. b130 has v9, v8, v6 and the comparison with them.
# Compilers: base, new = v10, v9, p1 and p2 (v10 with only one of its two parts).
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
root=$PWD; P=$root/new/.forkci/probes; t=$(mktemp -d); bad=0; export root t noci RESULT
for x in v9 p1 p2; do cp -a new "$x"; done
(cd v9 && patch -R -p1 -s < "$P/zz_v10/v9-to-v10.diff") || { echo "v9 not made"; exit 1; }
for x in p1 p2; do (cd "$x" && python3 "$P/zz_v10/parts10.py" "$x") || { echo "part $x not made"; exit 1; }; done
build() { mkdir -p "$t/b_$1"; cd "$root/$1" && VTMP=$t/b_$1 VCACHE=$t/b_$1 $noci ./v -cc gcc -cflags -O1 -o von cmd/v > "$t/b_$1.log" 2>&1; }
export -f build; printf '%s\n' new v9 p1 p2 | xargs -P 4 -I{} bash -c 'build {}'
for x in new v9 p1 p2; do [ -x "$x/von" ] || { echo "$x not built: $(tail -3 "$t/b_$x.log")"; exit 1; }; done
U=vlib/v/transform/value_storage_test.v; T=vlib/v/tests/generic_box_of_main_type_named_like_lib_type/generic_box_of_main_type_named_like_lib_type_test.v; M=vlib/v/tests/main_type_named_like_module_type_in_generics/main_test.v
echo "== tests: new must pass; v9 and p1 must fail in the first two, p2 in the first; at $SECONDS s"
one() { x=$1; f=$2; k=$x$(basename "$f"); mkdir -p "$t/w_$k"; (cd "$x" && VTMP=$t/w_$k VCACHE=$t/w_$k $noci timeout 400 ./von -silent test "$f") > "$t/o_$k" 2>&1; r=$?
  m=; case "$x $r $f" in "new 0 "*) ;; "new "*) m=BAD;; *" $M"|"p2 "*" $T") ;; *" 0 "*) m=BAD;; esac
  { echo "TEST $x rc=$r $m $f"; [ $r = 0 ] || grep -aE 'assert|error|panic|value|fn test_' "$t/o_$k" | head -12; } > "$t/r_$k"; }
export -f one; export M T; for x in new v9 p1 p2; do for f in $U $T $M; do echo "$x $f"; done; done | xargs -P 4 -L 1 bash -c 'one "$0" "$1"'
cat "$t"/r_*; ! grep -q ' BAD ' "$t"/r_* || bad=1
echo "== programs; at $SECONDS s"
(cd "$P" && ls -d tab_*/ box_*/ fn*/ sum_*_fn*/ pair_*/ iso_*/ is_*/ issue_*/) | tr -d / > "$t/l"
python3 "$P/zz_v10/run10.py" "$P" "$t/l" "$RESULT/programs.txt" 700 'default|-cc gcc|-no-parallel' "base=$root/base/v" "v9=$root/v9/von" "new=$root/new/von" || bad=1; cat "$RESULT/programs.txt"
python3 "$P/zz_v5/gen_v5.py" "$t/cells" | grep -E '^(new|old) ' > "$t/near" || { echo "PROGRAMS NOT MADE"; exit 1; }
# cell <name> : prints `C new:same|DIFF rc=<rc of new> <name>`, the C of new against that of v9.
cell() { n=$1; d=$t/s$SLOT; mkdir -p "$d"
  for x in v9 new; do mkdir -p "$d/$x"; (cd "$t/cells/$n/c" && VTMP=$d/$x VCACHE=$d/$x $noci timeout 100 "$root/$x/von" -no-parallel -nocache -o "$d/$x.c" . > "$d/$x.log" 2>&1); echo "rc=$?" > "$d/$x.txt"
    if [ -f "$d/$x.c" ]; then cat "$d/$x.c" >> "$d/$x.txt"; rm -f "$d/$x.c"; else cat "$d/$x.log" >> "$d/$x.txt"; fi
    sed -E -i "s#$d/$x#DIR#g; s#$root/(new|v9)/#/X/#g; s#\"/X/(von|v)\"#\"/X/V\"#g; s#(\"[^\"]*(/X/|DIR)[^\"]*\", )[0-9]+#\1N#g; s#__discard_[0-9]+_#__discard_H_#g; s#\b[0-9a-f]{7,40}\b#HASH#g" "$d/$x.txt"; done
  if cmp -s "$d/new.txt" "$d/v9.txt"; then r=same; else r=DIFF; fi; echo "C new:$r $(head -1 "$d/new.txt") $n"; }
export -f cell
echo "== C of the matrix programs, v10 against v9; at $SECONDS s"
cut -d' ' -f2 "$t/near" | timeout 500 xargs -P 4 --process-slot-var=SLOT -I{} bash -c 'cell {}' > "$RESULT/ccells.txt"
echo "listed $(wc -l < "$t/near"), done $(wc -l < "$RESULT/ccells.txt"): $(cut -d' ' -f2-3 "$RESULT/ccells.txt" | sort | uniq -c | tr '\n' ';')"
echo "== results of those with another C, against v9 (base = v9 in this list); at $SECONDS s"
grep 'new:DIFF' "$RESULT/ccells.txt" | cut -d' ' -f4 > "$t/diff"; head -40 "$t/diff" | tr '\n' ' '; echo
if [ -s "$t/diff" ]; then BASEV=$root/v9/von NEWV=$root/new/von MXJOBS=4 python3 "$P/zz_matrix/run.py" "$t/cells" "$t/diff" "$RESULT/matrix" 700
cut -d' ' -f1 "$RESULT/matrix.txt" | sort | uniq -c; grep -E '^(FIXED|REGRESSION|unsupported-changed)|UDIFF' "$RESULT/matrix.txt"; ! grep -qE '^(REGRESSION|unsupported-changed)|UDIFF' "$RESULT/matrix.txt" || bad=1; fi
echo "end at $SECONDS s"; exit $bad
