#!/usr/bin/env bash
# 36118 v9, and all of v8 (which never ran). v9 = v8 + the names of main types in transform/sum.v; v8 = v6 + the comparison of function arguments.
# Compilers: base, new = v9, v8, v6, alk (v9 with the lock of the arguments of v7).
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
root=$PWD; P=$root/new/.forkci/probes; t=$(mktemp -d); bad=0; export root t noci RESULT
S=vlib/v/transform/sum.v; ! cmp -s "new/$S" "base/$S" || { echo "no change in $S"; exit 1; }
for x in v8 v6 alk; do cp -a new "$x"; [ "$x" = alk ] || cp "base/$S" "$x/$S"
  [ "$x" = v8 ] || (cd "$x" && python3 "$P/zz_v8/parts8.py" "$x") || { echo "part $x not made"; exit 1; }; done
build() { o=-O1; [ "$1" != alk ] || o=-O0; mkdir -p "$t/b_$1"; cd "$root/$1" && VTMP=$t/b_$1 VCACHE=$t/b_$1 $noci ./v -cc gcc -cflags $o -o von cmd/v > "$t/b_$1.log" 2>&1; }
export -f build; printf '%s\n' new v8 v6 alk | xargs -P 4 -I{} bash -c 'build {}'
for x in new v8 v6 alk; do [ -x "$x/von" ] || { echo "$x not built: $(tail -3 "$t/b_$x.log")"; exit 1; }; done
U=vlib/v/transform/value_storage_test.v; T=vlib/v/tests/generic_box_of_main_type_named_like_lib_type/generic_box_of_main_type_named_like_lib_type_test.v; M=vlib/v/tests/main_type_named_like_module_type_in_generics/main_test.v
echo "== tests: new must pass; v8, v6 and alk must fail in the first two; at $SECONDS s"
one() { x=$1; f=$2; k=$x$(basename "$f"); mkdir -p "$t/w_$k"; (cd "$x" && VTMP=$t/w_$k VCACHE=$t/w_$k $noci timeout 400 ./von -silent test "$f") > "$t/o_$k" 2>&1; r=$?
  m=; case "$x $r $f" in "new 0 "*) ;; "new "*) m=BAD;; "alk "*"$M") ;; *" 0 $M") ;; *" $M") m=BAD;; *" 0 "*) m=BAD;; esac
  { echo "TEST $x rc=$r $m $f"; [ $r = 0 ] || grep -aE 'assert|error|panic|value|fn test_' "$t/o_$k" | head -12; } > "$t/r_$k"; }
export -f one; export M; for x in new v8 v6 alk; do for f in $U $T $M; do echo "$x $f"; done; done | xargs -P 4 -L 1 bash -c 'one "$0" "$1"'
cat "$t"/r_*; ! grep -q ' BAD ' "$t"/r_* || bad=1
echo "== programs; at $SECONDS s"
(cd "$P" && ls -d box_*/ fn*/ sum_*_fn*/ pair_*/ iso_*/ is_*/ issue_*/) | tr -d / > "$t/l"
python3 "$P/zz_v9/run9.py" "$P" "$t/l" "$RESULT/programs.txt" 700 'default|-cc gcc|-no-parallel' "base=$root/base/v" "v6=$root/v6/von" "v8=$root/v8/von" "new=$root/new/von" || bad=1; cat "$RESULT/programs.txt"
python3 "$P/zz_v5/gen_v5.py" "$t/cells" | grep -E '^(new|old) ' > "$t/near" || { echo "PROGRAMS NOT MADE"; exit 1; }
# cell <name> : prints `C v6:same|DIFF new:same|DIFF rc=<rc of new> <name>`, the C of v6 and of new against that of v8.
cell() { n=$1; d=$t/s$SLOT; mkdir -p "$d"
  for x in v8 v6 new; do mkdir -p "$d/$x"; (cd "$t/cells/$n/c" && VTMP=$d/$x VCACHE=$d/$x $noci timeout 100 "$root/$x/von" -no-parallel -nocache -o "$d/$x.c" . > "$d/$x.log" 2>&1); echo "rc=$?" > "$d/$x.txt"
    if [ -f "$d/$x.c" ]; then cat "$d/$x.c" >> "$d/$x.txt"; rm -f "$d/$x.c"; else cat "$d/$x.log" >> "$d/$x.txt"; fi
    sed -E -i "s#$d/$x#DIR#g; s#$root/(new|v8|v6)/#/X/#g; s#\"/X/(von|v)\"#\"/X/V\"#g; s#(\"[^\"]*(/X/|DIR)[^\"]*\", )[0-9]+#\1N#g; s#__discard_[0-9]+_#__discard_H_#g; s#\b[0-9a-f]{7,40}\b#HASH#g" "$d/$x.txt"; done
  r=; for x in v6 new; do if cmp -s "$d/$x.txt" "$d/v8.txt"; then r="$r $x:same"; else r="$r $x:DIFF"; fi; done; echo "C$r $(head -1 "$d/new.txt") $n"; }
export -f cell
echo "== C of the matrix programs: v6 must be the same as v8; at $SECONDS s"
cut -d' ' -f2 "$t/near" | timeout 500 xargs -P 4 --process-slot-var=SLOT -I{} bash -c 'cell {}' > "$RESULT/ccells.txt"
echo "listed $(wc -l < "$t/near"), done $(wc -l < "$RESULT/ccells.txt"): $(cut -d' ' -f2-4 "$RESULT/ccells.txt" | sort | uniq -c | tr '\n' ';')"; ! grep 'v6:DIFF' "$RESULT/ccells.txt" || bad=1
echo "== results of those with another C in v9, against v6 (base = v6 in this list); at $SECONDS s"
grep 'new:DIFF' "$RESULT/ccells.txt" | cut -d' ' -f5 > "$t/diff"
BASEV=$root/v6/von NEWV=$root/new/von MXJOBS=4 python3 "$P/zz_matrix/run.py" "$t/cells" "$t/diff" "$RESULT/matrix" 700
cut -d' ' -f1 "$RESULT/matrix.txt" | sort | uniq -c; grep -E '^(FIXED|REGRESSION|unsupported-changed)|UDIFF' "$RESULT/matrix.txt"; ! grep -qE '^(REGRESSION|unsupported-changed)|UDIFF' "$RESULT/matrix.txt" || bad=1
echo "end at $SECONDS s"; exit $bad
