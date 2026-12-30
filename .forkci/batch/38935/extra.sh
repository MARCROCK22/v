#!/usr/bin/env bash
# The tests near the change (NEAR in the settings) with the patched compiler; each failure runs again alone with both.
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 2400 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST; bad=0
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && $noci timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220; done < near-list
# Second part: the generated C of existing programs with both compilers, the time of both, and memory checks of printed containers.
root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export t root RESULT; P=$root/new/.forkci/probes
(cd base && timeout 420 "$BASEV" -cc gcc -cflags -O1 -o "$root/new/ob" cmd/v || echo BASE-O1-FAILED) & (cd new && timeout 420 "$NEWV" -cc gcc -cflags -O1 -o "$root/new/on" cmd/v || echo NEW-O1-FAILED) & wait
cd new || exit 1; mkdir -p "$RESULT/cdiff"; [ -x ob ] && [ -x on ] || exit 1
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/w/$k; mkdir -p "$d/b" "$d/n"
  VTMP=$d/b VCACHE=$d/b timeout 100 ./ob -no-parallel -nocache -o "$d/b.c" "$f" > /dev/null 2>&1; r1=$?
  VTMP=$d/n VCACHE=$d/n timeout 100 ./on -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC; [ $r1$r2 = 00 ] && ! cmp -s "$d/b.c" "$d/n.c" && { r=DIFFERENT-C; diff "$d/b.c" "$d/n.c" | head -60 > "$RESULT/cdiff/$k.diff"; }
  echo "$r rc=$r1/$r2 $f"; rm -f "$d/b.c" "$d/n.c"; }
export -f one
{ echo cmd/v; ls examples/*.v vlib/v/tests/aliases/*_test.v vlib/v/tests/builtin_strings_and_interpolation/*_test.v; } | timeout 420 xargs -P 4 -I{} bash -c 'one {}' | sort > "$RESULT/cdiff.txt"
echo "--- generated C"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c; grep -v '^same' "$RESULT/cdiff.txt" | head -40
echo "--- memory: address and leak sanitizers"
mem() { read -r p m c <<< "$1"; timeout 150 ./$c $m -cc gcc -cflags '-fsanitize=address -g' -o "$t/$p$m$c" "$P/$p" > "$t/$p$m$c.log" 2>&1 || { echo "MEM $p $m $c BUILD-FAILED"; grep -a error: "$t/$p$m$c.log" | head -2; return; }
  timeout 60 "$t/$p$m$c" > /dev/null 2> "$t/$p$m$c.err"; echo "MEM $p $m $c rc=$? $(grep -aoE 'ERROR: AddressSanitizer: [a-z-]+|SUMMARY: .*' "$t/$p$m$c.err" | tr '\n' ' ' | cut -c1-170)"; }
export -f mem; export P
for p in println interp str variable methods flow sum_type; do for m in -autofree -ownership; do for c in ob on; do echo "$p $m $c"; done; done; done | timeout 600 xargs -P 4 -I{} bash -c 'mem "{}"' | sort
echo "--- time of the compiler, ms (median of 7)"
ms() { local a=$(date +%s%N); "$@" > /dev/null 2>&1; echo $(( ($(date +%s%N) - a) / 1000000 )); }
for c in ob on ob on; do for i in 1 2 3 4 5 6 7; do ms ./$c -nocache -o "$t/o.c" cmd/v; done | sort -n | sed -n 4p | sed "s#^#TIME $c cmd/v #"; done
exit $bad
