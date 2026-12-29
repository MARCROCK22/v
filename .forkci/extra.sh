#!/usr/bin/env bash
# Review of 38921: other places for the fix, with the same programs and the nearest tests.
root=$PWD; R=$RESULT; export VJOBS=4; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"
step() { echo; echo "=== $* ($SECONDS s)"; }
cat > "$root/edit.py" <<'X'
import sys
kind, base, path = sys.argv[1:]
s = open(path if kind == 'both' else base).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (a, s.count(a)); s = s.replace(a, b)
if kind in ('ctx', 'both'):  # the exact specialization is checked and inferred again without the context
    rep("\t\t\tcall_ret := g.call_default_return_type(id)\n\t\t\tif declared_ret := g.tc.fn_ret_types[specialized] {",
        "\t\t\told_expected := g.expected_expr_type\n\t\t\tg.expected_expr_type = cgen_void_type\n\t\t\tdefer {\n\t\t\t\tg.expected_expr_type = old_expected\n\t\t\t}\n"
        "\t\t\tcall_ret := g.call_default_return_type(id)\n\t\t\tif declared_ret := g.tc.fn_ret_types[specialized] {")
if kind == 'nostr':  # call_default_return_type does not prefer an expected string or pointer
    rep("\tif g.expected_expr_type is types.Pointer {\n\t\treturn g.expected_expr_type\n\t}\n\tif g.expected_expr_type is types.String {\n\t\treturn g.expected_expr_type\n\t}\n\tif typ := g.tc.expr_type(id) {", "\tif typ := g.tc.expr_type(id) {")
open(path, 'w').write(s)
X
step "build the variants"
for k in ctx nostr both; do
  ( cp -r new "alt_$k" && python3 -I "$root/edit.py" $k base/vlib/v/gen/c/fn.v "alt_$k/vlib/v/gen/c/fn.v" && cd "alt_$k" && ./v -g -o vx cmd/v && mv vx v && ./v version; echo "$k rc=$?" ) > "$R/build_$k.log" 2>&1 &
done; wait; tail -n 2 "$R"/build_*.log
step "programs with the variants"
for k in ctx nostr both; do
  mkdir -p "r_$k/result"; ln -s "$root/base" "r_$k/base"; ln -s "$root/alt_$k" "r_$k/new"
  timeout 420 bash new/.forkci/probes.sh "$root/r_$k" default 6 > "$R/probes_$k.txt" 2>&1; cp "r_$k/result/"probes-*.txt "$R/probes_full_$k.txt"
  step "$k: $(tail -1 "$R/probes_$k.txt")"; grep 'new:WRONG' "$R/probes_$k.txt"
done
step "nearest tests: patch and variants"
for k in new alt_ctx alt_nostr alt_both; do
  ( cd $k; export VTEST_FAILED_LIST="$R/failed_$k.txt" VTEST_TIMEOUT=300 VTEST_HIDE_OK=1
    $noci timeout 480 ./v -silent test vlib/v/tests/generics vlib/v/tests/comptime vlib/v/gen/c vlib/datatypes vlib/arrays vlib/x/json2 > "$R/suite_$k.log" 2>&1; echo "$k rc=$?"; grep -a Summary "$R/suite_$k.log" | tail -1; sort -u "$R/failed_$k.txt" 2>/dev/null | head -40 )
  step "done $k"
done
exit 0
