# extra5.sh : five test files that timed out with the base compiler in the suite run and failed with the patched one:
# each one 3 times with each compiler, in its own temporary folder.
export RESULT; o=$RESULT/extra-five.txt; : > "$o"; export ROOT=$PWD
one() { # <round> <base|new> <test>
  d=$ROOT/x5/$1-$2-$3; mkdir -p "$d"; cd "$ROOT/$2"; s=$(date +%s)
  VTMP=$d/t VCACHE=$d/c timeout -k 5 100 env -u CI -u GITHUB_ACTIONS ./v -silent -nocache test "vlib/v/tests/$3_test.v" > "$d/log" 2>&1 < /dev/null; rc=$?
  echo "FIVE $3 $2 round=$1 rc=$rc $(( $(date +%s) - s ))s $(grep -a -m1 'test.v:[0-9]*: fn' "$d/log" | sed 's/.*_test.v:/line /')"
}
export -f one
for i in 1 2 3; do for t in autofree_returned_sum_variant autofree_returned_option_string_method_call autofree_appended_call_local ownership_reassign_after_move autofree_recursive_string_match; do for w in base new; do echo "$i $w $t"; done; done; done | xargs -P 4 -L1 bash -c 'one "$@"' _ >> "$o"
sort -k2,3 "$o"; exit 0
