#!/usr/bin/env bash
# Linux: the forms with a __global of the own module, base against new. Windows: the vmodules test alone, both compilers.
unset CI GITHUB_ACTIONS GITHUB_JOB; here=$(cd "$(dirname "$0")" && pwd); root=$(cd "$here/../.." && pwd)
if [ "$RUNNER_OS" = Linux ]; then timeout 1200 python3 "$here/probes/singles.py" "$BASEV" "$NEWV" "$RESULT"; exit; fi
. "$here/probes/vmod.sh"; vmod base "$BASEV" & vmod new "$NEWV" & wait
