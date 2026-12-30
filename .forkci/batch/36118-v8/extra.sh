#!/usr/bin/env bash
# 36118 v8 = v6 + the comparison of function arguments. Mutants: v6 (without it) and alk (lock of the arguments, as in v7).
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
root=$PWD; P=$root/new/.forkci/probes; t=$(mktemp -d); bad=0; export root t noci RESULT
for x in v6 alk; do cp -a new "$x" && (cd "$x" && python3 "$P/zz_v8/parts8.py" "$x") || { echo "part $x not made"; exit 1; }; done
build() { o=-O1; [ "$1" != alk ] || o=-O0; mkdir -p "$t/b_$1"; cd "$root/$1" && VTMP=$t/b_$1 VCACHE=$t/b_$1 $noci ./v -cc gcc -cflags $o -o von cmd/v > "$t/b_$1.log" 2>&1; }
export -f build; printf '%s\n' new v6 alk | xargs -P 3 -I{} bash -c 'build {}'
for x in new v6 alk; do [ -x "$x/von" ] || { echo "$x not built: $(tail -3 "$t/b_$x.log")"; exit 1; }; done
echo "== tests: new must pass; v6 must fail in the unit test, alk in both; at $SECONDS s"
U=vlib/v/transform/value_storage_test.v; T=vlib/v/tests/generic_box_of_main_type_named_like_lib_type/generic_box_of_main_type_named_like_lib_type_test.v
one() { x=$1; f=$2; k=$x$(basename "$f"); mkdir -p "$t/w_$k"; (cd "$x" && VTMP=$t/w_$k VCACHE=$t/w_$k $noci timeout 400 ./von -silent test "$f") > "$t/o_$k" 2>&1; r=$?
  m=; case "$x $r $f" in "new 0 "*) ;; "new "*) m=BAD;; *" 0 "*) [ "$x $f" = "v6 $T" ] || m=BAD;; esac
  { echo "TEST $x rc=$r $m $f"; [ $r = 0 ] || grep -aE 'assert|error|panic|value|fn test_' "$t/o_$k" | head -12; } > "$t/r_$k"; }
export -f one; export T; for x in new v6 alk; do for f in $U $T; do echo "$x $f"; done; done | xargs -P 3 -L 1 bash -c 'one "$0" "$1"'
cat "$t"/r_*; ! grep -q ' BAD ' "$t"/r_* || bad=1
echo "== programs with function types and pairs; at $SECONDS s"
(cd "$P" && ls -d fn*/ sum_*_fn*/ pair_*/ iso_*/) | tr -d / > "$t/l"
python3 "$P/zz_v8/run8.py" "$P" "$t/l" "$RESULT/functions.txt" 500 'default|-cc gcc|-no-parallel' "base=$root/base/v" "v6=$root/v6/von" "alk=$root/alk/von" "new=$root/new/von" || bad=1; cat "$RESULT/functions.txt"
python3 "$P/zz_v5/gen_v5.py" "$t/cells" | grep -E '^(new|old) ' > "$t/near" || { echo "PROGRAMS NOT MADE"; exit 1; }
# cell <name> : C of new and of v6; prints `C same|DIFF rc=<rc of new> <name>`.
cell() { n=$1; d=$t/s$SLOT; mkdir -p "$d"
  for x in new v6; do mkdir -p "$d/$x"; (cd "$t/cells/$n/c" && VTMP=$d/$x VCACHE=$d/$x $noci timeout 100 "$root/$x/von" -no-parallel -nocache -o "$d/$x.c" . > "$d/$x.log" 2>&1); echo "rc=$?" > "$d/$x.txt"
    if [ -f "$d/$x.c" ]; then cat "$d/$x.c" >> "$d/$x.txt"; rm -f "$d/$x.c"; else cat "$d/$x.log" >> "$d/$x.txt"; fi
    sed -E -i "s#$d/$x#DIR#g; s#$root/(new|v6)/#/X/#g; s#\"/X/(von|v)\"#\"/X/V\"#g; s#(\"[^\"]*(/X/|DIR)[^\"]*\", )[0-9]+#\1N#g; s#__discard_[0-9]+_#__discard_H_#g; s#\b[0-9a-f]{7,40}\b#HASH#g" "$d/$x.txt"; done
  r=same; cmp -s "$d/new.txt" "$d/v6.txt" || { r=DIFF; diff "$d/v6.txt" "$d/new.txt" 2>/dev/null | head -60 > "$RESULT/cdiff/$n.diff"; }
  echo "C $r $(head -1 "$d/new.txt") $n"; }
export -f cell; mkdir -p "$RESULT/cdiff"
echo "== C of the matrix programs, all must be the same as with v6; at $SECONDS s"
cut -d' ' -f2 "$t/near" | timeout 400 xargs -P 4 --process-slot-var=SLOT -I{} bash -c 'cell {}' > "$RESULT/ccells.txt"
echo "listed $(wc -l < "$t/near"), done $(wc -l < "$RESULT/ccells.txt"): $(cut -d' ' -f2,3 "$RESULT/ccells.txt" | sort | uniq -c | tr '\n' ';')"; ! grep '^C DIFF' "$RESULT/ccells.txt" || bad=1
echo "end at $SECONDS s"; exit $bad
