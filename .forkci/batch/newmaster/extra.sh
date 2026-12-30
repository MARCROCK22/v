#!/usr/bin/env bash
# The programs of this item with the newest master.
set -uo pipefail
root=$PWD; mkdir -p "$RESULT"
getv() { # <dir> <commit> : a checkout of vlang/v with a compiler of its own
  mkdir "$1" && ( cd "$1" && git init -q && git fetch -q --depth 1 https://github.com/vlang/v "$2" && git checkout -q FETCH_HEAD && tar -xf "$root/dl/base.tar" && ./v -o vn cmd/v && mv -f vn v && ./v version ); }
sub() { cp -r --reflink=auto "$1" "$2" && ( cd "$2" && git apply --whitespace=nowarn "$3" && ./v -o vn cmd/v > build.log 2>&1 && mv -f vn v || { echo "$2: BUILD FAILED"; tail -20 build.log; } ); }
clean() { env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VTMP="$root/tmp-$1" V3CACHE="$root/tmp-$1/cache" "${@:2}"; }
getv src 898767ef6cec15617d3c4e71162db14519fbe43c || exit 1
mkdir -p r2/result; ln -s ../src r2/base; ln -s ../src r2/new
bash new/.forkci/probes.sh "$root/r2" 'default|-cc gcc' 4 > /dev/null; cp r2/result/probes-*.txt "$RESULT/newmaster.txt"; grep '^PROBE' "$RESULT/newmaster.txt"; exit 0
