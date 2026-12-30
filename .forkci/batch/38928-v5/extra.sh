#!/usr/bin/env bash
# #38928, version 5, on top of #38937, version 3: self-build, cost, C of existing programs with both compilers, tests near the change.
source new/.forkci/config; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export VJOBS=4 t RESULT; bad=0
cp "$BASEV" new/ob; cp "$NEWV" new/on; cp "$BASEV" new/oc; cd new
echo "--- self-build"
if ./on -o v2 cmd/v && ./v2 run examples/hello_world.v && ./v2 -o v3 cmd/v && ./v3 run examples/hello_world.v; then echo "SELFBUILD ok"; else echo "SELFBUILD FAILED"; bad=1; fi
echo "--- cost: cmd/v to C, seconds and KB. Both compilers built without -prod from their own sources."
(cd ../base && "$BASEV" -o "$root/new/o0" cmd/v) || echo "no compiler from the base"
for i in 1 2 3; do for c in o0 v2; do VTMP=$t/c VCACHE=$t/c /usr/bin/time -f "COST $c %e s %U user %M KB" ./$c -nocache -o "$t/$c.c" cmd/v 2>&1 | grep COST; done; done
echo "--- C of existing programs, two compilers on the same files, without the version and the path of the compiler"
mkdir -p "$RESULT/cdiff"
one() { # <label> <compiler> <compiler> <flags> <file>
  f=$5; k=$1_$(echo "$f" | tr / _); d=$t/w/$k; mkdir -p "$d/b" "$d/n"
  VTMP=$d/b VCACHE=$d/b timeout 120 ./$2 $4 -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1; r1=$?
  VTMP=$d/n VCACHE=$d/n timeout 120 ./$3 $4 -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
  for x in b n; do [ ! -f "$d/$x.c" ] || sed -E -i "s#new/o[bcn]\b#new/oX#g; s#\b[0-9a-f]{7,40}\b#HASH#g; s#$d/$x#DIR#g" "$d/$x.c"; done
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC
  if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/b.c" "$d/n.c"; then r=DIFFERENT-C; diff "$d/b.c" "$d/n.c" | head -60 > "$RESULT/cdiff/$k.diff"; fi
  echo "$1 $r rc=$r1/$r2 $f"; [ $r1 = $r2 ] || tail -5 "$d/n.log" > "$RESULT/cdiff/$k.err"; : > "$d/b.c"; : > "$d/n.c"; }
export -f one
{ echo cmd/v; ls cmd/tools/*.v examples/*.v; find $CDIRS -name '*_test.v' | grep -v testdata; } > "$t/list"
{ echo cmd/v; ls cmd/tools/v[a-d]*.v examples/[f-n]*.v | head -30; } > "$t/list2"
run() { timeout "$1" xargs -P 4 -I{} bash -c "one $2 $3 $4 '$5' {}" < "$6" | sort > "$RESULT/cdiff_$2.txt"
  echo "C-$2: $(wc -l < "$6") programs, $(wc -l < "$RESULT/cdiff_$2.txt") done"; awk '{print $2}' "$RESULT/cdiff_$2.txt" | sort | uniq -c; grep -v " same " "$RESULT/cdiff_$2.txt" | head -40; }
run 240 serial ob on -no-parallel "$t/list"
run 60 parallel ob on '' "$t/list2"
head -8 "$t/list2" > "$t/list3"; run 40 control ob oc '' "$t/list3"
cd "$root"
echo "--- near"
export VTEST_HIDE_OK=1 VTEST_TIMEOUT=600 VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && timeout 700 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220; done < <(head -20 near-list)
exit $bad
