#!/usr/bin/env bash
# The compiler built by itself three times, the tests near the change, and the C of existing programs with both compilers.
root=$PWD; w=$root/xwork; mkdir -p "$w" "$RESULT/cdiff"; source new/.forkci/config; unset CI GITHUB_JOB GITHUB_ACTIONS
export VJOBS=4 root w RESULT CDIFF_FLAGS=${CDIFF_FLAGS--no-parallel}; bad=0
cp "$NEWV" new/on; cp "$BASEV" new/ob

if [ "${SELF:-1}" = 1 ]; then echo "--- self-build"
if (cd new && ./on -o v2 cmd/v && ./v2 -o v3 cmd/v && ./v3 run examples/hello_world.v) > "$w/self.log" 2>&1; then echo "SELFBUILD-3 ok"
else echo "SELFBUILD-3 FAILED"; tail -5 "$w/self.log"; bad=1; fi; fi

if [ -n "$NEAR" ]; then echo "--- the tests near the change"
export VTEST_HIDE_OK=1 VTEST_TIMEOUT=600 VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && timeout 3000 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > "$w/near-list"; unset VTEST_FAILED_LIST
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && timeout 600 "$NEWV" -silent test "$f") > "$w/n.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && timeout 600 "$BASEV" -silent test "$f") > "$w/b.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING
  # `compiler_errors_test.v` runs many files: say which of them fail on one side only.
  for x in b n; do grep -aoE '^FAIL .*' "$w/$x.log" 2>/dev/null | grep -oE '[^ ]+$' | sort -u > "$w/$x.set"; done
  [ $k = PREEXISTING ] && ! cmp -s "$w/b.set" "$w/n.set" && k=OTHER-FAILURES
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; [ $k = OTHER-FAILURES ] && { bad=1; diff "$w/b.set" "$w/n.set" | grep '^[<>]' | head -20; }; grep -aE 'assert|error:|panic|expected|found' "$w/n.log" | head -8 | cut -c1-220
  [ $k = NEW ] && { bad=1; cp "$w/n.log" "$RESULT/near-new-$(basename "$f").log"; }
done < "$w/near-list"; fi

[ -n "$CDIFF" ] || exit $bad
echo "--- C of existing programs, both compilers on the same files"
cd new || exit 1
one() { f=$1; k=$(echo "$f" | tr / _); d=$w/c/$k; mkdir -p "$d/b" "$d/n"
  VTMP=$d/b VCACHE=$d/b timeout 170 ./ob $CDIFF_FLAGS -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1; r1=$?
  VTMP=$d/n VCACHE=$d/n timeout 170 ./on $CDIFF_FLAGS -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
  for x in b n; do [ ! -f "$d/$x.c" ] || sed -E -i "s#new/o[bn]\b#new/oX#g; s#\b[0-9a-f]{7,40}\b#HASH#g; s#$d/$x#DIR#g" "$d/$x.c"; done
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC
  if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/b.c" "$d/n.c"; then r=DIFFERENT-C
    if [ -z "$CDIFF_FLAGS" ]; then # the parallel compiler may write another text each time
      mkdir -p "$d/m"; VTMP=$d/m VCACHE=$d/m timeout 170 ./ob -nocache -o "$d/m.c" "$f" > /dev/null 2>&1
      sed -E -i "s#new/o[bn]\b#new/oX#g; s#\b[0-9a-f]{7,40}\b#HASH#g; s#$d/m#DIR#g" "$d/m.c"; cmp -s "$d/b.c" "$d/m.c" || r=NOISE; : > "$d/m.c"; fi
    diff "$d/b.c" "$d/n.c" | head -80 > "$RESULT/cdiff/$k.diff"; fi
  echo "$r rc=$r1/$r2 $f"; [ $r1 = $r2 ] || tail -5 "$d/n.log" > "$RESULT/cdiff/$k.err"
  : > "$d/b.c"; : > "$d/n.c"; }
export -f one
{ echo cmd/v; ls examples/*.v cmd/tools/*.v; find $CDIFF -name '*_test.v' | grep -v testdata; } > "$w/list"
timeout 2700 xargs -P 4 -I{} bash -c 'one {}' < "$w/list" | sort > "$RESULT/cdiff.txt"
echo "programs $(wc -l < "$w/list") done $(wc -l < "$RESULT/cdiff.txt")"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c
grep -v '^same' "$RESULT/cdiff.txt" | head -60; grep ' cmd/v$' "$RESULT/cdiff.txt"
grep -q '^DIFFERENT-RC rc=0/' "$RESULT/cdiff.txt" && bad=1
exit $bad
