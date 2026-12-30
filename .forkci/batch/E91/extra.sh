#!/usr/bin/env bash
# E91. First the time of a build that compiles one new module beside cached ones, in a program without generic types and in one with them
# only in a cached signature. Then the tests near the change (the same text as extra-near.sh).
root=$PWD
times() { # <program> <compiler name> <compiler>
  t=$root/w/$1-$2; mkdir -p "$t/app" "$t/vm/answers" "$t/vm/lib" "$t/tmp"; cd "$t/app" || return
  sig='pub fn unused() int { return 3 }'; [ "$1" = generic ] && sig='pub fn unused() Box[int] { return Box[int]{3} }'
  printf 'module lib\n\npub struct Box[T] {\npub:\n\tvalue T\n}\n\npub fn used() int { return 1 }\n\n%s\n' "$sig" > ../vm/lib/lib.v
  printf 'import answers\nimport encoding.base64\nimport lib\nimport os\nimport strconv\n\nfn main() {\n\tn := strconv.atoi(os.args[0].len.str()) or { 0 }\n\tprintln(base64.encode_str("a").len + lib.used() + answers.answer() + n * 0)\n}\n' > main.v
  for i in 0 1 2 3 4 5 6 7; do printf 'module answers\n\npub fn answer() int { return %s }\n' "$i" > ../vm/answers/answers.v; b=$(date +%s%N)
    env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VMODULES="$t/vm" VTMP="$t/tmp" V3CACHE="$t/tmp/v3" V3_CACHE_TRACE=1 timeout -k 5 120 "$3" -cc gcc -show-timings -o ../prog . > ../log 2>&1; rc=$?
    [ $i = 0 ] && continue
    echo "$rc $(( ($(date +%s%N)-b)/1000000 )) $(awk '$1=="markused"{m=$2} $1=="transform"{t=$2} $1=="monomorphize"{g=$2} END {printf "%s %s %s", m+0, t+0, g+0}' ../log)"; done > ../times
  m=$(cut -d' ' -f2 ../times | sort -n | sed -n 4p)
  awk -v n="TIME $1 $2" -v med="$m" '{rc+=($1!=0); m+=$3; t+=$4; g+=$5} END {printf "%s: %d builds, %d failed, median %d ms, mean markused %.2f, transform %.2f, monomorphize %.2f ms\n", n, NR, rc, med, m/NR, t/NR, g/NR}' ../times
  cd "$root" || return
}
for p in plain generic; do times $p base "$BASEV"; times $p new "$NEWV"; done
rm -r w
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
