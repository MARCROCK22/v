#!/usr/bin/env bash
# Review of 38907 v2. In b1 two `-autofree` programs reached the limit of 180 s with the patched compiler: a hang or a queue?
# `-autofree` first builds a second compiler, v3_ownership. The key of its cache contains VMODULES, and all builds of a user take one
# lock (cmd/v/toolcache.v); probes.sh gives each program a VMODULES of its own. So: 1. the time of one build with each compiler,
# 2. the programs many times with the second compiler ready, 3. some builds at once as in probes.sh.
root=$PWD; t=$(mktemp -d); P=${P:-$root/new/.forkci/probes}; T0=$SECONDS; LIMIT=${LIMIT:-40}; TRIES=${TRIES:-30}; JOBS=${JOBS:-6}
export GITHUB_JOB=${GITHUB_JOB:-quick} # set as in b1: the second compiler is built without -prod
export t P LIMIT RESULT BASEV NEWV
step() { echo; echo "=== $* ($((SECONDS-T0)) s)"; }
ms() { echo $(($(date +%s%N)/1000000)); }
alive() { [ -d "/proc/$1" ] && ! grep -q '^State:.Z' "/proc/$1/status" 2>/dev/null; }
stacks() { # <session id> : what each process and thread of a hung try does
  ps -s "$1" -o pid,ppid,stat,wchan:32,etimes,time,args --forest | cut -c1-220
  for q in $(ps -s "$1" -o pid=); do
    echo "--- process $q: $(tr '\0' ' ' < "/proc/$q/cmdline" | cut -c1-300)"
    for k in /proc/"$q"/task/*; do echo "thread ${k##*/} $(cat "$k/comm") wchan=$(sudo -n cat "$k/wchan") syscall=$(sudo -n cat "$k/syscall")"; sudo -n cat "$k/stack"; done
    if command -v gdb > /dev/null; then sudo -n timeout 20 gdb -p "$q" -batch -ex 'thread apply all bt 30' < /dev/null; fi
  done
}
try() { # <base|new> <program> <number> <flags>
  w=$1; p=$2; n=$3; fl=$4; d=$t/$w.$p.$n; mkdir -p "$d/src" "$d/tmp" "$d/cache"; cp "$P/$p/main.v" "$d/src/"; v=$BASEV; [ "$w" = new ] && v=$NEWV
  cd "$d/src" || exit 1; s=$(ms)
  VTOOLS_CACHE_DIR=$t/tools.$w VMODULES=$t/vm.$w VTMP=$d/tmp VCACHE=$d/cache setsid "$v" $fl -autofree run . > "$d/out" 2> "$d/err" < /dev/null &
  pid=$!; end=$((s + LIMIT*1000))
  while alive $pid && [ "$(ms)" -lt $end ]; do sleep 0.1; done
  if alive $pid; then rc=HUNG; stacks $pid > "$RESULT/hung.$w.$p.$n.txt" 2>&1; pkill -9 -s $pid; else wait $pid; rc=$?; fi
  echo "$w $p rc=$rc $(($(ms) - s)) $(tr '\n' ' ' < "$d/out" | cut -c1-60)"
}
export -f try stacks alive ms

step "one build of v3_ownership with each compiler, both at once"
for w in base new; do ( v=$BASEV; [ $w = new ] && v=$NEWV; mkdir -p "$t/h.$w/tmp" "$t/tools.$w" "$t/vm.$w"; chmod 700 "$t/tools.$w"; cp "$P/q07_autofree_temporaries/main.v" "$t/h.$w/"; cd "$t/h.$w"; s=$(ms)
  VTOOLS_CACHE_VERBOSE=1 VTOOLS_CACHE_DIR=$t/tools.$w VMODULES=$t/vm.$w VTMP=$t/h.$w/tmp VCACHE=$t/h.$w/c timeout 300 "$v" -autofree run . > out 2> err < /dev/null
  echo "HELPER $w rc=$? $(($(ms) - s)) ms, $(find "$t/tools.$w" -maxdepth 1 -name 'v3_ownership-*' | wc -l) build"; grep '^>' err | cut -c1-160 ) & done; wait

step "$TRIES tries of each program with each compiler, $JOBS at once, limit $LIMIT s"
for n in $(seq "$TRIES"); do for w in base new; do
  printf '%s\0' "$w" q07_autofree_temporaries "$n" ''; [ $((n % 2)) = 0 ] || printf '%s\0' "$w" q06c_alias_autofree "$n" '-cc gcc'; done; done |
  xargs -0 -n 4 -P "$JOBS" bash -c 'try "$@"' _ > "$t/tries"
for w in base new; do for p in q07_autofree_temporaries q06c_alias_autofree; do
  grep "^$w $p " "$t/tries" | awk '{print $4}' | sort -n | awk -v k="TRIES $w $p" '{a[NR]=$1} END {print k ": " NR " tries, ms min " a[1] ", median " a[int((NR+1)/2)] ", max " a[NR]}'
  grep "^$w $p " "$t/tries" | cut -d' ' -f3,5- | sort | uniq -c; done; done
echo "HUNG $(grep -c 'rc=HUNG' "$t/tries") of $(wc -l < "$t/tries")"; for f in "$RESULT"/hung.*; do [ -f "$f" ] && { echo "##### ${f##*/}"; head -60 "$f"; }; done

step "5 programs at once, each with its own VMODULES and the default tool cache, as in probes.sh"
for i in 1 2 3 4 5; do ( d=$t/q$i; mkdir -p "$d/src" "$d/tmp" "$d/cache"; cp "$P/q07_autofree_temporaries/main.v" "$d/src/"; cd "$d/src"; s=$(ms)
  VTOOLS_CACHE_VERBOSE=1 VTMP=$d/tmp VCACHE=$d/cache VMODULES=$d/cache timeout 170 "$BASEV" -autofree run . > "$d/out" 2> "$d/err" < /dev/null; r=$?
  echo "$(($(ms) - s)) ms QUEUE base rc=$r" ; grep '^>' "$d/err" | sed 's/^/      /' | cut -c1-170 ) > "$t/q$i.log" & done; wait
for i in 1 2 3 4 5; do head -1 "$t/q$i.log"; done | sort -n; sed -n 2,3p "$t/q1.log"
step end
exit 0
