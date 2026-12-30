#!/usr/bin/env bash
# Compile time and C size of constants with many narrow operations (base against new), then the near tests as in extra-near.sh.
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
# The compiler of the run is a -g build and the base an optimized one: for the time, build the patched one as CI builds the base.
c=clang; command -v clang > /dev/null || c=gcc; cp "$BASEV" new/ob
(cd new && VJOBS=4 timeout 1200 ./ob self -prod -cc $c -parallel-cc -o ./op > "$RESULT/op-build.log" 2>&1); OP=$PWD/new/op; OB=$PWD/new/ob
[ -x "$OP" ] || { echo "TIME: the optimized build failed"; tail -5 "$RESULT/op-build.log"; OP=; }
mkdir -p big; cd big || exit 1
{ echo 'const n = u8(200)'; echo 'const table = ['; for i in $(seq 1 20000); do echo "	u64(n + u8($((i % 200)))),"; done; echo ']!'; echo 'fn main() { println(table[1]) }'; } > table.v
sed 's/u8(/u32(/g' table.v > control.v
{ echo 'const negatives = ['; for i in $(seq 1 20000); do echo "	i16(-$((i % 30000))),"; done; echo ']!'; echo 'fn main() { println(negatives[1]) }'; } > negatives.v
{ echo 'const c0 = u8(3)'; for i in $(seq 1 12); do echo "const c$i = c$((i - 1)) + c$((i - 1))"; done; echo 'const last = u64(c12) + 1'; echo 'fn main() { println(last) }'; } > chain.v
for p in control table negatives chain; do for r in 1 2 3 4 5; do for k in base new; do
  v=$OB; [ $k = new ] && v=$OP; [ -n "$v" ] || continue; s=$(date +%s%N)
  timeout 120 "$v" -nocache -o $p.$k.c $p.v > $p.$k.log 2>&1; rc=$?; e=$(date +%s%N)
  echo "TIME $p $k round=$r rc=$rc ms=$(((e - s) / 1000000)) c_bytes=$(stat -c %s $p.$k.c 2>/dev/null)"; done; done; done
cd ..
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 1500 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST; bad=0
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && $noci timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220
  [ $k = PREEXISTING ] && { echo "  on the base:"; grep -aE 'assert|error:|panic|timed out' "$RESULT/near.base.log" | head -3 | cut -c1-220; }; done < near-list
exit $bad
