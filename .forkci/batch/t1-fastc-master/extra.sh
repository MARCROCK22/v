#!/usr/bin/env bash
# The fastc backend compiles the compiler: prints the C of the line that fails, with the file name kept.
cd new || exit 1; out=$RESULT/fastc-line.txt; d=$(mktemp -d); export VTMP=$d
VFLAGS= timeout 300 "$NEWV" -b fastc -keepc -o "$d/vf" cmd/v > "$d/log" 2>&1; echo "rc=$?"; grep -E 'error' "$d/log" | head -5 | tee "$out"
l=$(grep -oE '[^ ]*\.c:[0-9]+: error' "$d/log" | head -1); f=${l%%:*}; n=$(echo "$l" | cut -d: -f2); ls -la "$f" 2>&1; [ -f "$f" ] && { awk -v n="$n" 'NR>n-60 && NR<n+8 {print NR": "$0}' "$f" | tee -a "$out"; }
exit 0
