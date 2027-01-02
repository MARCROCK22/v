#!/usr/bin/env bash
# The fastc backend compiles the compiler: keeps a copy of the C while it exists and prints the line that fails.
cd new || exit 1; d=$(mktemp -d); k=$d/copy; mkdir -p "$k"; export VTMP=$d
( while [ ! -f "$d/stop" ]; do for f in "$d"/.vf.fastc.*/src.unit*.c; do [ -f "$f" ] && ln -f "$f" "$k/$(basename "$f")" 2>/dev/null; done; sleep 0.02; done ) & w=$!
VFLAGS= timeout 300 "$NEWV" -b fastc -o "$d/vf" cmd/v > "$d/log" 2>&1; echo "rc=$?"; touch "$d/stop"; wait $w
grep -E 'error' "$d/log" | sed -E 's#/[^ ]*/##g' | head -5; l=$(grep -oE 'src\.unit[0-9]*\.c:[0-9]+: error' "$d/log" | head -1); f=$k/${l%%:*}; n=$(echo "$l" | cut -d: -f2)
ls "$k"; [ -f "$f" ] && { s=$(awk -v n="$n" 'NR<=n && /^[a-zA-Z_].*\) *\{/ {l=NR} END {print l}' "$f"); echo "function starts at $s"; sed -n "${s}p;$((n-12)),$((n+3))p" "$f" | cut -c1-500; }
exit 0
