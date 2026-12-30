#!/usr/bin/env bash
# probes.sh <root> <flag sets, split by |> <jobs> : runs each program of .forkci/probes with both compilers.
# A probe is a folder. Without a file `cmd` it is `v <flags> run .`; `cmd` holds a shell line that uses
# $V (compiler) and $F (flags). `expect` holds the right stdout. `only` holds a regex of flag sets.
here=$(cd "$(dirname "$0")" && pwd); root=$1; IFS='|' read -ra sets <<< "$2"; njobs=$3
os=${RUNNER_OS:-Linux}; exe=; [ "$os" = Windows ] && exe=.exe
work=$root/probework; mkdir -p "$work"; out=$root/result/probes-$os.txt; : > "$out"
one() { # <probe dir> <flag set>
  p=$1; s=$2; name=${p##*/}; key=$(echo "$name$s" | tr -c 'A-Za-z0-9_\n' _)
  [ -f "$p/only" ] && ! echo "$s" | grep -qE "$(cat "$p/only")" && return
  F=$s; [ "$s" = default ] && F=
  for w in base new; do
    d=$work/$key.$w; mkdir -p "$d/src" "$d/tmp" "$d/cache"; cp -r "$p/." "$d/src/"; rm -f "$d/src/cmd" "$d/src/expect" "$d/src/only"
    c='"$V" $F run .'; [ -f "$p/cmd" ] && c=$(cat "$p/cmd")
    # One VMODULES for each compiler: -autofree builds a second compiler for each VMODULES, one after the other. Programs that use the folder get their own.
    vm=$work/vmodules.$w; mkdir -p "$vm"; case $c in *VMODULES*) vm=$d/cache;; esac
    (cd "$d/src" && V=$root/$w/v$exe F=$F VTMP=$d/tmp VCACHE=$d/cache VMODULES=$vm timeout -k 5 180 bash -c "$c") > "$d/out" 2> "$d/err" < /dev/null; echo $? > "$d/rc"
    tr -d '\r' < "$d/out" > "$d/out2"; mv "$d/out2" "$d/out"
  done
  a=$work/$key.base; b=$work/$key.new; v=same; { cmp -s "$a/out" "$b/out" && cmp -s "$a/rc" "$b/rc"; } || v=DIFFERENT
  e=; if [ -f "$p/expect" ]; then
    e=" base:WRONG"; cmp -s "$p/expect" "$a/out" && e=" base:right"
    if cmp -s "$p/expect" "$b/out"; then e="$e new:right"; else e="$e new:WRONG"; fi; fi
  { echo "PROBE $name [$s] $v rc=$(cat "$a/rc")/$(cat "$b/rc")$e"
    if [ $v != same ] || [ "${e%WRONG}" != "$e" ] || [ "$(cat "$b/rc")" != 0 ]; then
      for w in base new; do echo "    $w out: $(head -c 700 "$work/$key.$w/out" | sed '2,$s/^/      /')"; echo "    $w err: $(head -c 900 "$work/$key.$w/err" | sed '2,$s/^/      /')"; done; fi
  } > "$work/$key.txt"
  rm -rf "$a" "$b"
}
for p in $(find "$here/probes" -mindepth 1 -maxdepth 1 -type d | LC_ALL=C sort); do for s in "${sets[@]}"; do
  while [ "$(jobs -rp | wc -l)" -ge "$njobs" ]; do sleep 0.1; done; one "$p" "$s" & done; done; wait
cat "$work"/*.txt >> "$out"; grep '^PROBE' "$out"; echo "$(grep -c '^PROBE' "$out") runs, $(grep -c 'new:WRONG' "$out") wrong with the patch"
! grep -q '^PROBE.*new:WRONG' "$out"
