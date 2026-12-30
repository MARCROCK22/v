vmod() { # <base|new> <compiler> : the test that never gave a complete result, in its own cache and temporary folder
  mkdir -p "$root/vm_$1/t" "$root/vm_$1/c"; s=$SECONDS
  (cd "$root/$1" && VTMP="$root/vm_$1/t" VCACHE="$root/vm_$1/c" VTEST_TIMEOUT=1500 timeout 1500 "$2" -silent test vlib/v/tests/vmodules_package_compile_regression_test.v) > "$RESULT/vmodules-$1-$RUNNER_OS.log" 2>&1 < /dev/null
  r=$?; echo "VMODULES $RUNNER_OS $1 rc=$r $((SECONDS-s))s $(grep -a 'Summary for all' "$RESULT/vmodules-$1-$RUNNER_OS.log" | tail -1)"; }
