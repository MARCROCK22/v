#!/usr/bin/env bash
# forkci.sh <step> : the steps of .github/workflows/zz_forkci.yml. Works in $PWD, which holds the
# checkouts new/ (patch) and base/ (master), and writes to result/.
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd)
OSES='ubuntu-24.04 windows-2025'; FLAGS='default|-cc gcc|-no-parallel'; SUITE_LINUX=; SUITE_WINDOWS=
SHARDS_LINUX=1; SHARDS_WINDOWS=1; BASE_RUN_CFG=; PROBE_JOBS=4; NEW_PROD=1
source "$here/config"
root=$PWD; exe=; [ "${RUNNER_OS:-}" = Windows ] && exe=.exe
os=${RUNNER_OS:-Linux}
[ "$1" = plan ] || mkdir -p "$root/result"
say() { echo "$*" | tee -a "$root/result/summary-$os-${tag:-programs}.txt"; }
# V must not see that it runs in CI: some tests skip themselves there.
noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"
# Windows: the launcher builds the ownership compiler with its own -prod, and gcc cannot assemble that file
# (vlang/v#40028). With any job name it is built without -prod, as in the CI of V. No test looks for this name.
[ "$os" = Windows ] && noci="env -u CI -u GITHUB_ACTIONS GITHUB_JOB=forkci-windows"
limit() { local s=$1; shift; if command -v timeout >/dev/null; then timeout -k 5 "$s" "$@"; else "$@"; fi; }
is_test_material() { case "$1" in *_test.v|*_test.*.v|*/testdata/*|vlib/v/tests/*|vlib/v/compiler_tests/*) return 0;; esac; return 1; }
overlay() { while read -r f; do if is_test_material "$f" && [ -f "$root/new/$f" ]; then mkdir -p "$root/base/$(dirname "$f")"; cp "$root/new/$f" "$root/base/$f"; fi; done < "$here/files"; }
build_one() { # builds an optimized ./v in the current checkout; starts from ./v if it exists
  if [ "$os" = Windows ]; then
    [ -f v.exe ] || cmd //c makev.bat || return 1
    pwsh -NoProfile -File .github/workflows/prepare_v.ps1 || return 1
  else
    GITHUB_JOB= V_CI_SOURCE_BUILD=1 V_CI_VPROD_PARALLEL_CC=1 sh .github/workflows/prepare_v.sh || return 1
  fi
  [ -d thirdparty/tcc ]
}
case "$1" in
plan)
  js() { python3 -c 'import json,sys;print(json.dumps(sys.argv[1:]))' "$@"; }
  echo "base=$BASE_SHA"; echo "base_run=$BASE_RUN_CFG"; echo "oses=$(js $OSES)"
  python3 - "$OSES" "$SUITE_LINUX" "$SHARDS_LINUX" "$SUITE_WINDOWS" "$SHARDS_WINDOWS" <<'P'
import json, sys
oses, sl, nl, sw, nw = sys.argv[1:]
out = []
for o in oses.split():
    suite, n = (sw, nw) if o.startswith('windows') else (sl, nl)
    if suite: out += [{'os': o, 'shard': i, 'shards': int(n)} for i in range(int(n))]
print('suites=' + json.dumps(out))
P
  ;;
build_base)
  cd base && build_one || exit 1
  mkdir -p "$root/dl" && tar -cf "$root/dl/base.tar" "v$exe" thirdparty/tcc && ls -la "$root/dl";;
build_new)
  # A missing compiler makes every later step fail. Without this, ./v would still be the one of master.
  failed() { rm -f "$root/new/v$exe" "$root/new/vnew$exe"; echo "BUILD FAILED: the patched compiler was not built, no result below is valid" | tee "$root/result/summary-0-build.txt"; exit 1; }
  { cd new && tar -xf "$root/dl/base.tar" && ./v$exe version; } || failed
  if [ "$NEW_PROD" = 1 ]; then build_one || failed; else ./v$exe -g -o "vnew$exe" cmd/v > "$root/result/build-new.log" 2>&1 && mv -f "vnew$exe" "v$exe" || { sed 's/\x1b\[[0-9;]*[A-Za-z]//g' "$root/result/build-new.log" | grep -aE -A8 'error|panic' | head -60; failed; }; fi
  ./v$exe version; mkdir -p "$root/up" && cp "v$exe" "$root/up/";;
fetch) # <os name> <run id> : puts the two compilers and tcc in the checkouts
  gh run download "${BASE_RUN:-$3}" -R "$GITHUB_REPOSITORY" -n "base-$2" -D dl || exit 1
  gh run download "$3" -R "$GITHUB_REPOSITORY" -n "new-$2" -D up || exit 1
  tar -xf dl/base.tar -C new && cp "up/v$exe" "new/v$exe" && chmod +x "new/v$exe" || exit 1
  if [ -d base ]; then tar -xf dl/base.tar -C base || exit 1; fi; new/v$exe version;;
deps)
  bash new/.github/workflows/disable_azure_mirror.sh >/dev/null 2>&1
  for i in 1 2 3; do sudo apt-get update -qq && sudo apt-get install -qq -y gobjc libobjc-14-dev libx11-dev libxi-dev libxcursor-dev libxrandr-dev libgl-dev libegl-dev libgl1-mesa-dri libsqlite3-dev >/dev/null && exit 0; sleep 5; done; exit 1;;
fmt)
  cd new; bad=0; n=0
  while read -r f; do
    case "$f" in *.v|*.vsh) ;; *) continue;; esac; [ -f "$f" ] || continue; n=$((n+1))
    ./v fmt -verify "$f" >/dev/null 2>&1 && continue
    if git -C ../base ls-files --error-unmatch "$f" >/dev/null 2>&1 && ! ./v fmt -verify "../base/$f" >/dev/null 2>&1; then say "FMT already unformatted on base: $f"; else bad=1; say "FMT needs formatting: $f"; fi
    d="$root/result/fmt_$(echo "$f" | tr / _)"; cp "$f" "$d"; ./v fmt -w "$d" >/dev/null 2>&1; diff -u "$f" "$d" > "$d.diff"; rm -f "$d"; head -40 "$d.diff"
  done < "$here/files"
  [ $bad = 0 ] && say "FMT ok ($n files)"; exit $bad;;
newtests)
  overlay; rc=0; k=0; IFS='|' read -ra sets <<< "$FLAGS"
  while read -r f; do
    case "$f" in */testdata/*) continue;; *_test.v|*_test.c.v) ;; *) continue;; esac; [ -f "new/$f" ] || continue; k=$((k+1))
    for s in "${sets[@]}"; do
      fl=$s; [ "$s" = default ] && fl=
      for w in base new; do
        (cd $w && limit 900 $noci ./v$exe $fl -silent test "$f") > "result/newtest_$w.log" 2>&1 < /dev/null; r=$?
        eval "r_$w=$r"; { echo "##### $w [$s] $f rc=$r"; tail -60 "result/newtest_$w.log"; } >> "result/newtests-$os.log"
      done
      v=ok; [ "$r_new" = 0 ] || { v=NEW-FAILS; rc=1; }; [ "$r_base" = 0 ] && v="$v (passes on base too)"
      say "NEWTEST $v [$s] $f base=$r_base new=$r_new"
    done
  done < "$here/files"
  rm -f result/newtest_*.log; [ $k = 0 ] && say "NEWTESTS none"; exit $rc;;
probes)
  [ -d "$here/probes" ] || { say "PROBES none"; exit 0; }
  bash "$here/probes.sh" "$root" "${PROBE_FLAGS:-$FLAGS}" "$PROBE_JOBS"; rc=$?
  cat "result/probes-$os.txt" >> "result/summary-$os-programs.txt"; exit $rc;;
selfbuild)
  cd new && $noci ./v$exe -o ./v2$exe cmd/v && ./v2$exe version && $noci ./v2$exe run examples/hello_world.v && say "SELFBUILD ok" || { say "SELFBUILD FAILED"; exit 1; };;
fastc) # the fastc backend must still build the patched compiler (first step of vlib/v/gen/fastc/compiler_bootstrap_test.v)
  cd new; VFLAGS= limit 300 ./v$exe -b fastc -o "$root/vfastc$exe" cmd/v > "$root/result/fastc-build.log" 2>&1 < /dev/null; r=$?; rm -f "$root/vfastc$exe"
  if [ $r = 0 ]; then say "FASTC-BUILD ok"; else say "FASTC-BUILD FAILS rc=$r: $(grep -aE 'error|unsupported|panic' "$root/result/fastc-build.log" | sed -E 's#/[^ ]*/##g' | head -1 | cut -c1-250)"; exit 1; fi;;
extra)
  [ -f "$here/extra.sh" ] || exit 0
  BASEV="$root/base/v$exe" NEWV="$root/new/v$exe" RESULT="$root/result" bash "$here/extra.sh" 2>&1 | tee "result/extra-$os.log"; exit "${PIPESTATUS[0]}";;
suite)
  tag="suite$2"; s=$SUITE_LINUX; [ "$os" = Windows ] && s=$SUITE_WINDOWS
  if [ "$os" = Windows ]; then (cd new && $noci ./v.exe vlib/db/sqlite/install_thirdparty_sqlite.vsh) > "$root/result/sqlite.log" 2>&1 || say "SQLITE was not installed: the orm tests fail"; fi
  cd new; find $s -type f \( -name '*_test.v' -o -name '*_test.c.v' \) | grep -v '/testdata/' | LC_ALL=C sort | awk -v n="$3" -v i="$2" '(NR-1)%n==i' > "$root/shard.txt"
  export VTEST_FAILED_LIST="$root/failed.part" VTEST_TIMEOUT=1200 VTEST_HIDE_OK=1 VTEST_SHOW_LONGEST_BY_TOTALTIME=5 VJOBS=4
  # Parts of 150 files: a longer command line does not fit on Windows, and each start of `v test` writes its own list of failures.
  split -l 150 -d "$root/shard.txt" "$root/part."; rc=0; : > "$root/result/failed.txt"; : > "$root/result/suite.log"
  for p in "$root"/part.*; do rm -f "$root/failed.part"
    xargs $noci ./v$exe -silent test < "$p" >> "$root/result/suite.log" 2>&1 || { rc=$?; [ -s "$root/failed.part" ] || say "SUITE ERROR: $(basename "$p") failed without a list of failures, see suite.log"; }
    [ ! -f "$root/failed.part" ] || { cat "$root/failed.part"; echo; } >> "$root/result/failed.txt"
  done
  tail -c 6000 "$root/result/suite.log"
  touch "$root/result/failed.txt"; n=$(grep -c . "$root/result/failed.txt")
  say "SUITE $os shard $2/$3: $(wc -l < "$root/shard.txt" | tr -d ' ') files, rc=$rc, failed=$n; $(grep -a 'Summary for all V' "$root/result/suite.log" | grep -oE '[0-9]+ (failed|passed|skipped|total)' | awk '{c[$2]+=$1} END {for (k in c) printf "%s %s, ", c[k], k}')"
  if [ $rc != 0 ]; then echo SUITE_FAILED=1 >> "$GITHUB_ENV"; [ "$n" = 0 ] && { say "SUITE ERROR: no list of failures, see suite.log"; exit 1; }; fi; exit 0;;
classify)
  tag="suite$2"; tar -xf dl/base.tar -C base || exit 1; overlay; bad=0
  # The default of 300 s is not enough for the first test that builds the full compiler, and every later test then builds it again.
  export VTEST_TIMEOUT=1200
  # The job has a limit: what is not compared in time is listed, so that the results are still uploaded.
  end=$(( ${JOB_START:-$(date +%s)} + 8400 )); [ "$os" != Windows ] || (cd base && $noci ./v.exe vlib/db/sqlite/install_thirdparty_sqlite.vsh) > /dev/null 2>&1
  while read -r f; do f=$(echo "$f" | tr -d '\r' | tr '\\' '/'); [ -z "$f" ] && continue; [ "$(date +%s)" -lt "$end" ] || { say "FAIL-NOT-COMPARED (no time left) $f"; bad=1; continue; }; case "$f" in */new/vlib/*) f="vlib/${f#*/new/vlib/}";; */new/cmd/*) f="cmd/${f#*/new/cmd/}";; esac
    l="result/fail_$(echo "$f" | tr / _)"
    (cd new && limit 2400 $noci ./v$exe -silent test "$f") > "$l.new.log" 2>&1 < /dev/null; rn=$?
    if [ ! -f "base/$f" ]; then rb=absent; else (cd base && limit 2400 $noci ./v$exe -silent test "$f") > "$l.base.log" 2>&1 < /dev/null; rb=$?; fi
    if [ $rn = 0 ]; then say "FAIL-ONCE (passes alone; base rc=$rb) $f"; elif [ "$rb" != 0 ] && [ "$rb" != absent ]; then
      why() { grep -a -m1 -oE '(_test\.v:[0-9]+: fn .*|error: .*|[Tt]imed out.*|timeout.*|panic.*)' "$1" | cut -c1-160; }
      # Another reason on the base is no proof that the base has the same failure.
      if [ "$(why "$l.base.log")" = "$(why "$l.new.log")" ]; then say "FAIL-PREEXISTING $f"; else say "FAIL-DIFFERENT $f"; bad=1; fi; say "    base rc=$rb: $(why "$l.base.log")"; say "    new  rc=$rn: $(why "$l.new.log")"; else say "FAIL-NEW $f"; bad=1; tail -40 "$l.new.log"; fi
  done < result/failed.txt; exit $bad;;
*) echo "unknown step $1"; exit 2;;
esac
