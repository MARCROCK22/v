#!/usr/bin/env bash
# E92. Modules of vlib that come from the cache with the change (mcp, net.grpc, text.font, v.gen.v): real programs are built twice, the second
# time with one more function, and the C compiler must accept both. Then the tests of cmd/tools/vmcp and the tests near the change (extra-near.sh).
root=$PWD; export root RESULT BASEV NEWV
apps() { # <base|new> <cc>
  w=$1; cc=$2; V=$BASEV; [ "$w" = new ] && V=$NEWV; t=$root/w/$w-$cc; mkdir -p "$t/tmp"; cd "$root/w/tree-$w-$cc" || return
  for p in examples/mcp/server.v examples/mcp/conformance_server.v examples/grpc/client.v examples/grpc/server.v examples/veb/di/main.v cmd/tools/vfmt.v cmd/tools/vmcp; do
    f=$p; [ -d "$p" ] && f=$p/vmcp.v; line="APP $p [$cc] $w:"
    for s in 1 2; do [ $s = 2 ] && printf '\nfn added_for_the_second_build() {}\n' >> "$f"; b=$(date +%s%N)
      env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VTMP="$t/tmp" V3CACHE="$t/tmp/v3" V3_CACHE_TRACE=1 timeout -k 5 300 "$V" $([ "$cc" = default ] || echo "-cc $cc") -o "$t/prog" "$p" > "$t/log" 2>&1; rc=$?
      line+=" build $s rc=$rc $(( ($(date +%s%N)-b)/1000000 )) ms;"
      [ $rc = 0 ] || { mkdir -p "$RESULT/logs"; head -c 6000 "$t/log" > "$RESULT/logs/$(echo "$p" | tr / _)-$cc-$w-$s.log"; }; done
    echo "$line misses in build 2: $(grep -oE 'cache (miss|fallback): .*' "$t/log" | cut -c1-140 | sort -u | tr '\n' ';')"; done
}
export -f apps
mkdir w; for w in base new; do for cc in gcc default; do d=w/tree-$w-$cc; mkdir $d; cp -r $w/examples $w/cmd $w/v.mod $d/; done; done
for cc in gcc default; do for w in base new; do echo "$w $cc"; done; done | xargs -P 2 -n 2 bash -c 'apps "$0" "$1"' | LC_ALL=C sort
rm -r w
(cd new && env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600 timeout 900 "$NEWV" -silent test cmd/tools/vmcp > "$RESULT/vmcp.new.log" 2>&1; echo "VMCP TESTS new rc=$?: $(grep -a Summary "$RESULT/vmcp.new.log" | tail -1)")
grep -aq 'failed' <(grep -a Summary "$RESULT/vmcp.new.log") && (cd base && env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600 timeout 900 "$BASEV" -silent test cmd/tools/vmcp > "$RESULT/vmcp.base.log" 2>&1; echo "VMCP TESTS base rc=$?: $(grep -a Summary "$RESULT/vmcp.base.log" | tail -1)")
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
