# regressions near the change, with the patched compiler; a failure is run again with the base one
export VTEST_HIDE_OK=1 VTEST_FAILED_LIST=$RESULT/near-failed.txt VJOBS=4
cd new
timeout 900 env -u CI -u GITHUB_ACTIONS -u GITHUB_JOB "$NEWV" -silent test vlib/v/tests/generics vlib/v/transform/embedded_receiver_scope_test.v vlib/v/transform/monomorphize_test.v vlib/v/compiler_tests/explicit_receiver_type_args_test.v > "$RESULT/near.log" 2>&1; echo "near rc=$?"; tail -5 "$RESULT/near.log"
cd ../base
[ -s "$RESULT/near-failed.txt" ] && while read -r f; do [ -z "$f" ] && continue; f="vlib/${f#*vlib/}"; timeout 200 env -u CI -u GITHUB_ACTIONS "$BASEV" -silent test "$f" >/dev/null 2>&1; echo "NEAR-FAILED $f base rc=$?"; done < "$RESULT/near-failed.txt"
exit 0
