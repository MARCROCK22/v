#!/usr/bin/env bash
# Linux: both sources built the same way by the base compiler, then generated C, instruction counts and the vmodules test.
unset CI GITHUB_ACTIONS GITHUB_JOB; here=$(cd "$(dirname "$0")" && pwd); root=$(cd "$here/../.." && pwd); mkdir -p "$root/o"
vmod() { # <base|new> <compiler> : the test that never gave a complete result, in its own cache and temporary folder
  mkdir -p "$root/vm_$1/t" "$root/vm_$1/c"; s=$SECONDS
  (cd "$root/$1" && VTMP="$root/vm_$1/t" VCACHE="$root/vm_$1/c" VTEST_TIMEOUT=1500 timeout 1500 "$2" -silent test vlib/v/tests/vmodules_package_compile_regression_test.v) > "$RESULT/vmodules-$1-$RUNNER_OS.log" 2>&1 < /dev/null
  r=$?; echo "VMODULES $RUNNER_OS $1 rc=$r $((SECONDS-s))s $(grep -a 'Summary for all' "$RESULT/vmodules-$1-$RUNNER_OS.log" | tail -1)"; }
vmod base "$BASEV" & vmod new "$NEWV" &
(sudo apt-get install -qq -y valgrind > /dev/null 2>&1 || echo 'no valgrind') & apt=$!
for w in base new; do (cd "$root/$w" && VCACHE="$root/o/cb_$w" VTMP="$root/o/cb_$w" && export VCACHE VTMP && mkdir -p "$VCACHE" && "$BASEV" -prod -cc gcc -o "$root/$w/vopt" cmd/v > "$root/o/build_$w.log" 2>&1; echo "BUILD $w rc=$?") & b="$b $!"; done; wait $apt $b
norm() { sed -E "s#$root/(base|new)/#ROOT/#g; s#/(vopt|v)\b#/V#g; s#$root/o/(c_)?(base|new)_?#O/#g" "$1"; }
gen() { # <name> <flags and source> : the source of new/ with both compilers
  n=$1; shift; p=
  for w in base new; do (cd "$root/new" && c="$root/o/c_$w$n" && mkdir -p "$c" && cp "$root/$w/vopt" "$root/new/vopt_$w" && VCACHE="$c" VTMP="$c" "$root/new/vopt_$w" -nocache -o "$root/o/${w}_$n.c" "$@" > "$root/o/${w}_$n.log" 2>&1; echo $? > "$root/o/${w}_$n.rc") & p="$p $!"; done; wait $p
  for w in base new; do norm "$root/o/${w}_$n.c" | sed "s#vopt_$w#V#g" > "$root/o/n_${w}_$n"; done
  if [ -s "$root/o/n_base_$n" ] && cmp -s "$root/o/n_base_$n" "$root/o/n_new_$n"; then echo "GENC $n same ($(wc -l < "$root/o/n_new_$n") lines)"; else echo "GENC $n DIFFERENT rc=$(cat "$root/o/base_$n.rc")/$(cat "$root/o/new_$n.rc") $(diff "$root/o/n_base_$n" "$root/o/n_new_$n" | grep -c '^[<>]') lines"; diff "$root/o/n_base_$n" "$root/o/n_new_$n" | cut -c1-300 | head -20; tail -3 "$root/o/new_$n.log"; fi; }
ins() { # <name> <source> : instructions of the compiler with one thread
  n=$1; shift; p=
  for w in base new; do (cd "$root/new" && c="$root/o/i_$w$n" && mkdir -p "$c" && VCACHE="$c" VTMP="$c" timeout 1200 valgrind --tool=cachegrind --cache-sim=no --cachegrind-out-file=/dev/null "$root/new/vopt_$w" -no-parallel -nocache -o "$c/x.c" "$@" 2>&1 | grep 'I *refs' | sed "s/^/INSTR $n $w /") & p="$p $!"; done; wait $p; }
gen cmd_v cmd/v; gen cmd_v_nopar -no-parallel cmd/v; gen vfmt cmd/tools/vfmt.v; gen vdoc cmd/tools/vdoc; gen tetris examples/tetris
ins hello examples/hello_world.v & h=$!; ins cmd_v cmd/v; wait $h
wait
