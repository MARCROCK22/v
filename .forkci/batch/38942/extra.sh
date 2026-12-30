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
# Generated C and time of normal programs, with both compilers built in the same way by the base compiler.
o=$RESULT/extra-38942.txt; : > "$o"; d=$PWD/xt; mkdir -p "$d"; B=$PWD/base/v
for w in base new; do (cd "$w" && VTMP=$d/t VCACHE=$d/c "$B" -prod -cc gcc -o "$PWD/vt" cmd/v) > "$d/$w.log" 2>&1 || { echo "BUILD $w failed" >> "$o"; tail -5 "$d/$w.log" >> "$o"; }; done
cp base/vt "$d/vbase"; cp new/vt "$d/vnew"; cp "$d/vbase" base/vt1; cp "$d/vnew" base/vt2
cd base; for p in cmd/v cmd/tools/vfmt.v cmd/tools/vdoc examples/2048/2048.v; do n=$(echo "$p" | tr '/.' '__')
  for i in 1 2 3 4 5 6 7; do for w in vt1 vt2; do s=$(date +%s%N); VTMP=$d/t VCACHE=$d/c ./$w -o "$d/$w.$n.c" $p > "$d/$w.$n.log" 2>&1 || echo "FAILED $w $p: $(head -2 "$d/$w.$n.log")" >> "$o"
    echo "$(( ($(date +%s%N) - s) / 1000000 ))" >> "$d/$w.$n.times"; done; done
  for w in vt1 vt2; do echo "TIME $p $w (vt1 = base, vt2 = patched): median $(sort -n "$d/$w.$n.times" | sed -n 4p) ms of $(sort -n "$d/$w.$n.times" | tr '\n' ' ')" >> "$o"; done
  cmp "$d/vt1.$n.c" "$d/vt2.$n.c" > /dev/null 2>&1 && echo "C of $p: the same" >> "$o" || echo "C of $p: $(diff "$d/vt1.$n.c" "$d/vt2.$n.c" | grep -c '^[<>]') different lines: $(diff "$d/vt1.$n.c" "$d/vt2.$n.c" | head -6)" >> "$o"; done
cat "$o"; exit $bad
