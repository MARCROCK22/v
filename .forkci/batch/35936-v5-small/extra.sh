#!/usr/bin/env bash
# Version 5 of 35936: compile time of cmd/v with both compilers built in the same way (-prod, by the base compiler), then
# the tests near the change (NEAR in the settings) with that build of the patched compiler.
source new/.forkci/config
d=$PWD/xt; mkdir -p "$d"
for w in base new; do
  (cd "$w" && VTMP=$d/t VCACHE=$d/c "$BASEV" -prod -cc gcc -o "$PWD/vt" cmd/v) > "$d/$w.log" 2>&1 || { echo "BUILD $w failed"; tail -20 "$d/$w.log"; }
done
if [ -x base/vt ] && [ -x new/vt ]; then
  # Both compile the same source, from one folder: only the compiler differs.
  cp base/vt base/vt1; cp new/vt base/vt2
  (cd base && for i in 1 2 3 4 5 6 7 8; do for w in vt1 vt2; do
    s=$(date +%s%N); VTMP=$d/t VCACHE=$d/c ./$w -nocache -o "$d/$w.c" cmd/v > "$d/$w.err" 2>&1; rc=$?
    echo "$w $(( ($(date +%s%N) - s) / 1000000 )) $rc"; done; done) > "$d/times"
  for w in vt1 vt2; do echo "TIME $w (vt1 = base, vt2 = patched): median $(awk -v w=$w '$1==w {print $2}' "$d/times" | sort -n | sed -n 5p) ms of $(awk -v w=$w '$1==w {print $2 "(rc " $3 ")"}' "$d/times" | sort -n | tr '\n' ' ')"; done
  if cmp -s "$d/vt1.c" "$d/vt2.c"; then echo "C of cmd/v: the same"; else echo "C of cmd/v: $(diff "$d/vt1.c" "$d/vt2.c" | grep -c '^[<>]') different lines"; diff "$d/vt1.c" "$d/vt2.c" | head -10; fi
  mv new/v new/v-debug && cp new/vt new/v && rm -f base/vt1 base/vt2
fi
[ -n "${NEAR:-}" ] || exit 0
noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 2400 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST; bad=0
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && $noci timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic|undeclared' "$RESULT/near.new.log" | head -5 | cut -c1-260; done < near-list
exit $bad
