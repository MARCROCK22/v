#!/usr/bin/env bash
# Windows, gcc -prod and the ownership compiler: which options build it? Two builds at once (4 cores).
cd new || exit 1; n="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"
t() { local name=$1; shift; local s=$SECONDS; $n timeout 1500 "$NEWV" -prod -d ownership -gc none -prealloc "$@" -o "$name.exe" cmd/v > "$RESULT/$name.log" 2>&1; echo "$name rc=$? $((SECONDS-s))s $(grep -aoE 'too many sections \([0-9]+\)' "$RESULT/$name.log" | head -1) $(grep -aE 'error|plugin needed' "$RESULT/$name.log" | head -1 | cut -c1-160)"; }
printf 'fn main() {\n\tprintln(1)\n}\n' > h.v
(cd ../base && $n "$BASEV" -autofree run ../new/h.v 2>&1 | grep -v '^$' | head -4 | cut -c1-220; echo "user command with the -prod compiler: rc=${PIPESTATUS[0]}")
t nolto -no-lto & t nolto_bigobj -no-lto -cflags -Wa,-mbig-obj & wait
t parallel_cc -parallel-cc & t size -Os & wait
for x in nolto nolto_bigobj parallel_cc size; do [ -f $x.exe ] && { echo "$x runs: $(./$x.exe -autofree run h.v 2>&1 | head -2 | tr '\n' ' ')"; ls -la $x.exe | awk '{print $5}'; }; done
exit 0
