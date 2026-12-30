#!/usr/bin/env bash
# #39086: prints of the types of a spawned local closure, and all programs with the candidate fixes switched on (V_C86).
cd new || exit 1
one() { p=$1; mode=$2; src=$PWD/.forkci/probes/$p; d=$(mktemp -d); cp "$src/main.v" "$d/"
  (cd "$d" && V_C86=$mode VTMP=$d VCACHE=$d/c timeout 170 "$NEWV" run main.v > out 2> err; echo $? > rc)
  r=WRONG; [ "$(cat "$d/rc")" = 0 ] && cmp -s "$d/out" "$src/expect" && r=ok
  { echo "$mode $r rc=$(cat "$d/rc") $p"; [ $r = ok ] || { grep -aE 'error|panic' "$d/err" "$d/out" | head -2 | sed "s#$d##g" | cut -c1-220; head -3 "$d/out" | cut -c1-160; }; } > "$RESULT/cand_${mode}_$p.txt"; }
export -f one
for m in none clone expr both; do echo "--- candidate: $m"; ls .forkci/probes | xargs -P 4 -I{} bash -c "one {} $m"; cat "$RESULT"/cand_"$m"_*.txt; done
echo "--- prints"
dbg() { p=$1; mode=$2; d=$(mktemp -d); cp ".forkci/probes/$p/main.v" "$d/"
  (cd "$d" && V_DBG86=1 V_C86=$mode VTMP=$d VCACHE=$d/c timeout 170 "$NEWV" -no-parallel run main.v) > "$RESULT/dbg_${p}_$mode.txt" 2>&1; }
for p in list value named plain; do dbg $p none & dbg $p clone & wait; done
for f in "$RESULT"/dbg_*.txt; do echo "== $(basename "$f")"; grep -a DBG86 "$f" | cut -c1-600 | head -40; done
exit 0
