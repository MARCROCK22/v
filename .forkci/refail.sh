#!/usr/bin/env bash
# refail.sh : runs each test of the list alone with the compiler in ./t, and keeps one log for each.
set -uo pipefail
root=$PWD; os=$RUNNER_OS; exe=; [ "$os" = Windows ] && exe=.exe
mkdir -p "$root/result"; cp "l/.forkci/list-$os.txt" "$root/list.txt"; cd t
export VTEST_TIMEOUT=1200 VJOBS=1 exe root
unset GITHUB_JOB CI GITHUB_ACTIONS
one() { local f=$1 l; l="$root/result/$(echo "$f" | tr / _).log"
  [ -f "$f" ] || { echo "absent" > "$l"; echo "RC absent $f"; return; }
  local s=$SECONDS; "./v$exe" -silent test "$f" > "$l" 2>&1 < /dev/null; echo "RC $? $f $((SECONDS-s))s"; }
export -f one
# The first test that needs it builds the full compiler (minutes): do that alone, so that the others do not wait or build it again.
one "$(grep -m1 autofree_sum_variant_clone "$root/list.txt")" | tee "$root/result/rc.txt"
tr -d '\r' < "$root/list.txt" | grep -v autofree_sum_variant_clone | xargs -P 4 -I{} bash -c 'one "$1"' _ {} | tee -a "$root/result/rc.txt"
