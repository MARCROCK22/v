#!/usr/bin/env bash
# The cases of the review of 38930 with the base and the patched ownership compiler, then the tests near the change.
here=$(cd "$(dirname "$0")" && pwd); source new/.forkci/config; export RESULT; root=$PWD; t0=$SECONDS
export CASES=$here/probes/matrix S=$here/probes/scripts SHOW='ret_local_lit ret_param_lit manual_loop'
for w in base new; do (cd "$root/$w" && ./v -d ownership -gc none -prealloc -o "$root/$w/v_own" cmd/v || echo "own build failed: $w") & done; wait
for w in base new; do SHOW="$SHOW" bash "$S/matrix.sh" "${w}_ownership" "$root/$w/v_own" -ownership & done; wait
for w in base new; do bash "$S/matrix.sh" "${w}_autofree" "$root/$w/v_own" -autofree & done; wait
for m in ownership autofree; do echo "== -$m: case, base, patched"; join "$RESULT/matrix_base_$m.txt" <(sed 's/^\([^ ]*\) /\1 || /' "$RESULT/matrix_new_$m.txt") | cut -c1-330; done
echo "matrices after $((SECONDS-t0))s"
noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=900
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 1500 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST; bad=0
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && $noci timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220; done < near-list
exit $bad
