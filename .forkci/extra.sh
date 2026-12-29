#!/usr/bin/env bash
# Iteration: every form alone for every kind of clash, on Linux.
[ "${RUNNER_OS:-}" = Linux ] || exit 0
here=$(cd "$(dirname "$0")" && pwd); export -n CI GITHUB_ACTIONS GITHUB_JOB; unset CI GITHUB_ACTIONS GITHUB_JOB
timeout 1500 python3 "$here/probes/singles.py" "$BASEV" "$NEWV" "$RESULT"
