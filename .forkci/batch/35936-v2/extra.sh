#!/usr/bin/env bash
# Version 2 of 35936: the cost of the scan of the file heads, the time of a check of the compiler, and the tests near the change.
root=$PWD; mkdir -p "$root/bench"; cat > "$root/bench/main.v" <<'X'
import os
import time
import v.pref

fn main() {
	mut sources := []string{}
	for f in os.walk_ext(os.args[1], '.v') {
		sources << os.read_file(f) or { continue }
	}
	mut names := []string{}
	mut t := time.new_stopwatch()
	for s in sources {
		names << pref.declared_module_in_source(s)
	}
	declared := t.elapsed().microseconds()
	mut hits := 0
	t = time.new_stopwatch()
	for i, s in sources {
		if pref.own_name_import_in_source(s, names[i]).len > 0 {
			hits++
		}
	}
	own := t.elapsed().microseconds()
	println('${sources.len} files: declared ${declared} us, own_name_import ${own} us, ${hits} hits')
}
X
(cd new && ./v -cc gcc -cflags -O2 -o "$root/bench/bench" "$root/bench/main.v" && for i in 1 2 3; do "$root/bench/bench" "$root/new/vlib"; done) 2>&1 | sed 's/^/BENCH /'
for i in 1 2 3 4; do for w in base new; do
  s=$(date +%s%N); (cd $w && ./v -nocache -o "$root/bench/$w.c" cmd/v) > /dev/null 2>&1; echo "CHECK $w rc=$? $(( ($(date +%s%N) - s) / 1000000 )) ms"
done; done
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
