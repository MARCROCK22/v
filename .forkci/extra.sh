# 1. each of the two changes alone, 2. a unit test of fn_literal_type_text, 3. generated C of cmd/v and of tests with closures.
root=$PWD; t=$(mktemp -d); part=${PART:-near}
cp "$NEWV" base/vn   # the patched compiler on the unmodified sources: the same input for both
cat > "$t/unit.v" <<'V'
module transform

import v.flat
import v.types

fn test_type_text_of_a_literal_has_the_parameters_after_the_captures() {
	mut a := flat.FlatAst.new()
	mut tc := types.TypeChecker.new(&a)
	mut t := new_transformer(mut a, &tc, map[string]bool{})
	first := a.add_node(flat.Node{ kind: .ident, value: 'first' })
	second := a.add_node(flat.Node{ kind: .ident, value: 'second', is_mut: true })
	param := a.add_node(flat.Node{ kind: .param, value: 'x', typ: flat.source_type_int })
	body := a.add_node(flat.Node{ kind: .return_stmt })
	literal := t.add_with_children([first, second, param, body], flat.Node{
		kind: .fn_literal
		typ:  flat.source_type_string
	})
	for prefix_scan in [false, true] {
		t.prefix_param_scan = prefix_scan
		assert flat.source_type_name(t.fn_literal_type_text(a.nodes[literal])) == 'fn (int) string'
	}
}
V
if [ "$part" = near ]; then
variant() { # <name> <file to take from the base>
  d=$root/$1; git -C new worktree add -q --detach "$d" HEAD && mkdir -p "$d/thirdparty" && cp -r new/thirdparty/tcc "$d/thirdparty/" && cp "$NEWV" "$d/v0" || { echo "VARIANT $1 no checkout"; return; }
  cp "base/$2" "$d/$2"; cp "$t/unit.v" "$d/vlib/v/transform/zz_review_test.v"
  (cd "$d" && VTMP=$t/$1 VCACHE=$t/$1 ./v0 -o v cmd/v) > "$RESULT/$1.build.log" 2>&1 || { echo "VARIANT $1 build failed"; return; }
  for f in vlib/v/tests/generics/generic_local_closure_returning_container_test.v vlib/v/tests/generics/generics_closure_fn_direct_call_test.v vlib/v/transform/zz_review_test.v; do
    (cd "$d" && VTMP=$t/$1 VCACHE=$t/$1 timeout 170 ./v test "$f") > "$t/$1.log" 2>&1; echo "VARIANT $1 $f rc=$?"; { echo "#### $f"; tail -40 "$t/$1.log"; } >> "$RESULT/$1.tests.log"; done
  for p in s01_captures_plain b09_captures; do (cd "new/.forkci/probes/$p" && VTMP=$t/$1 VCACHE=$t/$1 timeout 100 "$d/v" -building-v run .) > "$t/$1.$p" 2>> "$RESULT/$1.tests.log"; r=$?
    cmp -s "$t/$1.$p" "new/.forkci/probes/$p/expect" && r="$r right" || r="$r WRONG"; echo "VARIANT $1 -building-v $p rc=$r"; done
}
mkdir -p "$t/only_monomorphize" "$t/only_type_propagation"
variant only_monomorphize vlib/v/transform/type_propagation.v &
variant only_type_propagation vlib/v/transform/monomorphize.v &
wait
cp "$t/unit.v" new/vlib/v/transform/zz_review_test.v; (cd new && timeout 170 ./v test vlib/v/transform/zz_review_test.v) > "$RESULT/unit.log" 2>&1; echo "UNIT with the whole patch rc=$?"
fi
cd base; mkdir -p "$RESULT/cdiff"
norm() { sed -E "s#$2/[bn]#TMP#g; s#/base/(v|vn)\b#/base/V#g" "$1"; }
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/c/$k; mkdir -p "$d/b" "$d/n"
  VTMP=$d/b VCACHE=$d/b timeout 100 ./v -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1; rb=$?
  VTMP=$d/n VCACHE=$d/n timeout 100 ./vn -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; rn=$?
  r=same
  if [ $rb != 0 ] || [ $rn != 0 ]; then r="rc=$rb/$rn"; [ $rb = $rn ] || { r="$r DIFFERENT"; tail -8 "$d/b.log" "$d/n.log" > "$RESULT/cdiff/$k.err"; }
  elif ! cmp -s <(norm "$d/b.c" "$d") <(norm "$d/n.c" "$d"); then
    r=DIFFERENT; diff <(norm "$d/b.c" "$d") <(norm "$d/n.c" "$d") | head -200 > "$RESULT/cdiff/$k.diff"; fi
  echo "CDIFF $r $f $(wc -c < "$d/b.c" 2>/dev/null)"; }
export -f one norm; export t RESULT
near='vlib/v/tests/(generics|closures|fns)/'
{ grep -rlE '= fn( |\[| \[)' vlib/v/tests --include=*_test.v; } | LC_ALL=C sort > "$t/all"
if [ "$part" = near ]; then { echo cmd/v; grep -E "$near" "$t/all"; } > "$t/list"; else grep -vE "$near" "$t/all" > "$t/list"; fi
timeout 900 xargs -P 4 -I{} bash -c 'one {}' < "$t/list" > "$RESULT/cdiff.txt"
echo "listed $(wc -l < "$t/list")"; awk '{print $2}' "$RESULT/cdiff.txt" | sort | uniq -c; grep -v '^CDIFF same' "$RESULT/cdiff.txt" | head -60
exit 0
