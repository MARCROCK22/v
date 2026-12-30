#!/usr/bin/env bash
# Second review of 35173: existing tests, mutants, a variant with the proposed fixes, generated C, cost.
root=$PWD; R=$RESULT; export VJOBS=2; T0=$SECONDS
P=$root/new/.forkci/probes; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"
MU=vlib/v/markused/markused.v; cp "new/$MU" "$root/mu.keep"
step() { echo; echo "=== $* ($((SECONDS-T0)) s)"; }

step "all tests of vlib/v/markused, patch then base"
(cd new && $noci timeout 900 ./v -silent test vlib/v/markused > "$R/markused_new.log" 2>&1; echo "new rc=$?"; grep -aE 'FAIL|error:|Summary' "$R/markused_new.log" | head -30) &
(cd base && $noci timeout 900 ./v -silent test vlib/v/markused > "$R/markused_base.log" 2>&1; echo "base rc=$?"; grep -aE 'FAIL|error:|Summary' "$R/markused_base.log" | head -10) &
(cd new && $noci timeout 300 ./v test vlib/v/markused/call_helpers_test.v 2>&1 | tail -25) &
wait

step "optimized compiler"
(cd new && ./v -cc gcc -cflags -O2 -o "$root/new/vfast" cmd/v > "$R/build_n.log" 2>&1; echo "new rc=$?")

step "variants: which of the changed tests fail without each part"
TESTS="vlib/v/markused/decl_cache_and_const_roots_test.v vlib/v/tests/comptime/comptime_call_void_test.v vlib/v/tests/comptime/comptime_for_in_default_field_value_test.v"
export TESTS root R P MU noci
mut() { m=$1; t=$root/tree_$m; mkdir "$t"; (cd new && tar -cf - --exclude=.git .) | tar -xf - -C "$t"; cd "$t" || exit
  python3 -I "$P/variant.py" "$MU" "$m" || exit; o=; [ "$m" = fixed ] && o='-cc gcc -cflags -O1'
  ./vfast $o -o "vm_$m" cmd/v > "$R/vm_$m.log" 2>&1 || { echo "MUTANT $m BUILD FAILED"; tail -20 "$R/vm_$m.log"; exit; }
  for f in $TESTS; do $noci timeout 300 "./vm_$m" -silent test "$f" > "$R/mut_$m.log" 2>&1; echo "MUTANT $m $(basename "$f") rc=$?"; grep -aE 'assert|Left|Right|error:' "$R/mut_$m.log" | head -3; done; }
export -f mut
printf '%s\n' fixed no_toplevel_loop no_loop_node no_default_marker no_receiver_struct no_receiver_array | VJOBS=1 xargs -P 4 -I{} bash -c 'mut {} > "$R/mutant_{}.txt" 2>&1'; cat "$R"/mutant_*.txt

step "programs of this review with the variant 'fixed'"
one() { p=$1; n=${p##*/}; d=$(mktemp -d); cp -r "$p/." "$d/"; mkdir "$d.x"; for f in cmd expect only; do [ -f "$d/$f" ] && mv "$d/$f" "$d.x/"; done
  c='"$V" $F run .'; [ -f "$d.x/cmd" ] && c=$(cat "$d.x/cmd")
  (cd "$d" && V=$root/tree_fixed/vm_fixed F= VTMP=$d.x VCACHE=$d.x/c timeout 120 bash -c "$c" > "$d.x/o" 2> "$d.x/e" < /dev/null); rc=$?
  if [ -f "$d.x/expect" ]; then cmp -s "$d.x/o" "$d.x/expect" && echo "FIXED $n right" || { echo "FIXED $n WRONG rc=$rc: $(head -c 300 "$d.x/o" | tr '\n' '~') / $(head -c 500 "$d.x/e" | tr '\n' '~')"; }; else echo "FIXED $n rc=$rc $(head -c 200 "$d.x/o" | tr '\n' '~')"; fi; }
export -f one; find "$P" -mindepth 1 -maxdepth 1 -type d -not -name '*__ctl' | LC_ALL=C sort | xargs -P 4 -I{} bash -c 'one {}' | LC_ALL=C sort > "$R/fixed.txt"; grep -c right "$R/fixed.txt"; grep -v right "$R/fixed.txt"

step end
exit 0
