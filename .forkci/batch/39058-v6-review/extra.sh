#!/usr/bin/env bash
# compiler_errors_test.v with the patched compiler, and with the base if it fails. The sample gg_code.vv needs the X11
# headers, which the job does not have, and its failure stops the test before the error samples: V_CI_MUSL=1 only skips it.
source new/.forkci/config; export VJOBS=4 V_CI_MUSL=1 VTEST_TIMEOUT=2000 RESULT
run() { (cd "$1" && env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS timeout 2000 "$2" -silent test vlib/v/compiler_errors_test.v) > "$RESULT/errors.$1.log" 2>&1; rc=$?
  echo "ERRORS $1 rc=$rc after ${SECONDS}s"; grep -a "Summary for" "$RESULT/errors.$1.log"
  grep -aoE "^(.\[[0-9A-Z]+)*FAIL +\[ *[0-9]+/[0-9]+\].*" "$RESULT/errors.$1.log" | grep -oE "vlib/[^ ]+" | sort -u > "$RESULT/errors.$1.txt"; return $rc; }
run new "$NEWV" && exit 0
run base "$BASEV"; echo "failed with the patch only:"; comm -13 "$RESULT/errors.base.txt" "$RESULT/errors.new.txt"
[ -z "$(comm -13 "$RESULT/errors.base.txt" "$RESULT/errors.new.txt")" ]
