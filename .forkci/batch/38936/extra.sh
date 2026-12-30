#!/usr/bin/env bash
# extra-near.sh, then extra-selfc.sh (generated C of cmd/v and tools, and TIME lines). The result is the one of the tests.
near() (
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
exit $bad
)
selfc() (
o=$RESULT/extra-selfc.txt; : > "$o"; d=$PWD/xc; mkdir -p "$d"
norm() { sed -E "s#$PWD/(base|new)#ROOT#g; s/[0-9a-f]{7,40}//g" "$1" > "$1.n"; }
for w in base new; do ( cd "$w"; for p in cmd/v cmd/tools/vfmt.v cmd/tools/vdoc examples/hello_world.v examples/json.v examples/tetris; do [ -e "$p" ] || continue; n=$(echo "$p" | tr '/.' '__'); VCACHE=$d/c$w VTMP=$d/t$w ./v -o "$d/$w-$n.c" "$p" > "$d/$w-$n.log" 2>&1 || echo "$w $p rc=$?" >> "$o"; done ); done
for f in "$d"/base-*.c; do n=${f##*/base-}; [ -f "$d/new-$n" ] || { echo "missing new $n" >> "$o"; continue; }; norm "$f"; norm "$d/new-$n"; if cmp -s "$f.n" "$d/new-$n.n"; then echo "same C $n $(wc -c < "$f")" >> "$o"; else echo "DIFFERENT C $n $(diff "$f.n" "$d/new-$n.n" | grep -c '^[<>]') lines" >> "$o"; diff "$f.n" "$d/new-$n.n" | head -20 >> "$o"; fi; done
for i in 1 2 3 4 5; do for w in base new; do s=$(date +%s%N); ( cd "$w"; ./v -o "$d/time.c" cmd/v > /dev/null 2>&1 ); echo "TIME $w $i $(( ($(date +%s%N) - s) / 1000000 )) ms" >> "$o"; done; done
cat "$o"; exit 0
)
near; rc=$?; selfc; exit $rc
