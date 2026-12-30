#!/usr/bin/env bash
# extra-cmpc.sh (only cmd/v and the tests of CDIRS), then extra-near.sh.
(
# Both compilers on the same files (the ones of new/): the exit code and the generated C, or with CMP_CHECK=1 only the exit code and the
# messages of `-check`. CDIRS in the settings: folders whose tests are compared too. With CMP_TIME=1 also the time of both for cmd/v; with CMP_SKIP=1 only that.
source new/.forkci/config; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export VJOBS=1 CMP_CHECK t RESULT; mkdir -p "$RESULT/cdiff"
cp "$BASEV" new/ob; cp "$NEWV" new/on; cd new || exit 1
norm() { sed -E "s#new/o[bn]\b#new/oX#g; s#\b[0-9a-f]{7,40}\b#HASH#g; s#$d/[bn]#DIR#g; s#\./o[bn]\b#./oX#g" "$1"; }
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/w/$k; mkdir -p "$d/b" "$d/n"
  if [ "${CMP_CHECK:-}" = 1 ]; then
    VTMP=$d/b VCACHE=$d/b timeout 120 ./ob -check "$f" > "$d/b.txt" 2>&1; r1=$?; VTMP=$d/n VCACHE=$d/n timeout 120 ./on -check "$f" > "$d/n.txt" 2>&1; r2=$?
  else
    VTMP=$d/b VCACHE=$d/b timeout 170 ./ob -no-parallel -nocache -enable-globals -o "$d/b.c" "$f" > "$d/b.log" 2>&1; r1=$?
    VTMP=$d/n VCACHE=$d/n timeout 170 ./on -no-parallel -nocache -enable-globals -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
    for x in b n; do if [ -f "$d/$x.c" ]; then mv "$d/$x.c" "$d/$x.txt"; else mv "$d/$x.log" "$d/$x.txt"; fi; done
  fi
  for x in b n; do norm "$d/$x.txt" > "$d/$x.norm"; done
  r=same; cmp -s "$d/b.norm" "$d/n.norm" || { r=DIFFERENT; diff "$d/b.norm" "$d/n.norm" | head -80 > "$RESULT/cdiff/$k.diff"; }
  [ $r1 = $r2 ] || r=DIFFERENT-RC; echo "$r rc=$r1/$r2 $f"; rm -rf "$d"; }
export -f one norm
{ echo cmd/v; find ${CDIRS:-vlib/v/tests/consts} -name '*_test.v' | grep -v testdata; } > "$t/list"
[ "${CMP_SKIP:-}" = 1 ] && : > "$t/list"
timeout 600 xargs -r -P 4 -I{} bash -c 'one {}' < "$t/list" | sort > "$RESULT/cdiff.txt"
echo "programs $(wc -l < "$t/list"), done $(wc -l < "$RESULT/cdiff.txt")"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c; grep -v '^same' "$RESULT/cdiff.txt" | head -60
rm -rf "$t"; ! grep -q '^DIFFERENT-RC rc=0/' "$RESULT/cdiff.txt"
); c=$?
(
# The tests near the change (NEAR in the settings) with the patched compiler; each failure runs again alone with both.
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 2400 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST; bad=0
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && $noci timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220; [ $k = PREEXISTING ] && { echo "  on the base:"; grep -aE 'assert|error:|panic|timed out' "$RESULT/near.base.log" | head -3 | cut -c1-220; }; done < near-list
exit $bad
); n=$?
exit $((c | n))
