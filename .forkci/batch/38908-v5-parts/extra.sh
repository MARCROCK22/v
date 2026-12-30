# 38908 v5: the tests and the programs without each part of the patch, and a matrix of alias kinds and expressions.
source new/.forkci/config; P=$PWD/new/.forkci/probes; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export t RESULT P root VTEST_HIDE_OK=1 VJOBS=4 VTEST_TIMEOUT=600
echo "--- optimised compilers, both in new/ so that they read the same vlib"
(cd base && "$BASEV" -cc gcc -cflags -O1 -o "$root/new/ob" cmd/v || echo BASE-O1-FAILED) & (cd new && "$NEWV" -cc gcc -cflags -O1 -o "$root/new/on" cmd/v || echo NEW-O1-FAILED) & wait
echo "--- the tests and the programs without each part (four copies at the same time)"
cat > "$t/part.py" <<'PY'
import sys
v = sys.argv[1]; M = 'vlib/v/transform/monomorphize.v'; T = 'vlib/v/transform/transform.v'
def rep(a, b, f=M):
    s = open(f).read(); assert s.count(a) == 1, (s.count(a), a); open(f, 'w').write(s.replace(a, b))
OLD = 't.generic_call_arg_type_for_inference('
P = {
 'nothing': [],
 'own-args': [('decl GenericFnDecl, args []u32) {\n\tif !t.generic_decl_is_receiver_method(decl.node) {', 'decl GenericFnDecl, args []u32) {\n\tif true || !t.generic_decl_is_receiver_method(decl.node) {')],
 'condition': [('if t.generic_args_contain_alias(own_args, decl.module) {', 'if true || t.generic_args_contain_alias(own_args, decl.module) {')],
 'recorded': [('if call.call_type_args().len > 0 || !t.valid_node_id(id) { return call }', 'if true || !t.valid_node_id(id) { return call }')],
 'before-branches': [('if call_type_args.len > 0 {\n\t\t\t\t\tt.set_node', 'if false && call_type_args.len > 0 {\n\t\t\t\t\tt.set_node', T)],
 'checked': [('if !is_cloning {\n\t\t// In a cloned', 'if false && !is_cloning {\n\t\t// In a cloned')],
 'passed': [('if typ == inferred {\n\t\ttyp = t.type_with_more_aliases(t.passed_value_type', 'if false && typ == inferred {\n\t\ttyp = t.type_with_more_aliases(t.passed_value_type')],
 'passed-index': [("if node.kind == .index && node.value != 'range' {\n\t\tmut container", "if false && node.kind == .index && node.value != 'range' {\n\t\tmut container")],
 'passed-deref': [('if node.kind == .prefix && node.op == .mul {\n\t\tpointer := t.arg', 'if false && node.kind == .prefix && node.op == .mul {\n\t\tpointer := t.arg')],
 'passed-or': [('if node.kind in [.or_expr, .postfix] {\n\t\treturn t.optional_base_type(t.arg', 'if false && node.kind in [.or_expr, .postfix] {\n\t\treturn t.optional_base_type(t.arg')],
 'passed-branch': [('if tails.len == 0 || tails[0] == id { return 0 }\n\treturn t.argument_type', 'if true || tails[0] == id { return 0 }\n\treturn t.argument_type')],
 'fields': [('typ := t.field_type_with_aliases(base_type, node.value, field_type)', 'typ := field_type')],
 'array-calls': [('array_type := t.array_call_type_with_aliases(node, builtin_type)', 'array_type := builtin_type')],
 'call': [('if t.generic_type_text_contains_alias(concrete_ret_id, call_module) {', 'if false && t.generic_type_text_contains_alias(concrete_ret_id, call_module) {')],
 'structure': [('if target := t.alias_structure_for_param(param, arg) {', 'if target := t.alias_structure_for_param(param, u32(0)) {')],
 'field-chain': [('lookup_type := t.trim_pointer_type(t.normalize_type_alias_chain(base_type))', 'lookup_type := t.trim_pointer_type(t.normalize_type_alias(base_type))')],
 'composite': [('composite_id := t.inference_alias_structure(typ_id, module_name) or { typ_id }', 'composite_id := typ_id')],
 'cloned': [('arg_type = t.generic_composite_inference_alias_type(arg_type, t.cur_module)', 'arg_type = t.generic_inference_alias_target(arg_type, t.cur_module)')],
 'retarget': [('mut arg_type := t.argument_type_with_aliases(clone_arg_id, t.cur_module)', 'mut arg_type := ' + OLD + 'clone_arg_id)')],
 'retarget-implicit': [('mut raw_arg_type := t.argument_type_with_aliases(arg_id, t.cur_module)', 'mut raw_arg_type := ' + OLD + 'arg_id)')],
 'variadic': [('inferred_arg_type := t.argument_type_with_aliases(value_id, t.cur_module)', 'inferred_arg_type := ' + OLD + 'value_id)')],
 'embedded': [('source_type := t.type_with_more_aliases(pointer_base(declared), field_type, t.cur_module)', 'source_type := if declared == 0 { declared } else { field_type }')],
}
if v == 'names': print('\n'.join(P))
else:
    for r in P[v]: rep(*r)
PY
part() { v=$1; d=$t/part-$v; mkdir -p "$d/c"; cp -r new/cmd new/vlib new/thirdparty new/v.mod "$d/" 2>/dev/null; cd "$d" || return
  o=$d/out; { python3 -B -I "$t/part.py" "$v" && "$root/new/on" -g -o "$d/pv" cmd/v; } > "$d/b" 2>&1 || { { echo "PART $v BUILD-FAILED"; tail -5 "$d/b"; } > "$o"; cd "$root"; return; }
  : > "$o"
  for T in vlib/v/tests/generics/generic_receiver_method_alias_argument_test.v vlib/v/tests/generics/generics_method_on_receiver_aliases_types_test.v vlib/v/transform/monomorphize_test.v; do
    timeout 300 ./pv "$T" > "$d/l" 2>&1; echo "PART $v rc=$? $(basename "$T")" >> "$o"; grep -aE '> assert|error:' "$d/l" | head -4 | cut -c1-200 >> "$o"; done
  for p in "$P"/*/; do n=$(basename "$p"); case $n in pm1_*|k_*) continue;; esac; [ -f "$p/expect" ] && [ ! -f "$p/cmd" ] || continue
    cp -r "$p" "$d/pp-$n"; (cd "$d/pp-$n" && VTMP=$d/c VCACHE=$d/c timeout 60 "$d/pv" run . > "$d/out-$n" 2> /dev/null); cmp -s "$d/out-$n" "$p/expect" && echo "right $n" || echo "WRONG $n"; done > "$d/progs"
  cd "$root"; rm -r "$d/vlib" "$d/thirdparty" "$d/cmd"; }
export -f part
part nothing; N=$t/part-nothing; cat "$N/out"; [ ! -f "$N/progs" ] || echo "PART nothing programs: $(grep -c right "$N/progs") right, wrong: $(grep WRONG "$N/progs" | cut -d' ' -f2 | tr '\n' ' ')"
python3 -B -I "$t/part.py" names | grep -v '^nothing$' > "$t/names"; xargs -P 4 -I{} bash -c 'part {}' < "$t/names"
# the programs with another output than with the full patch: right with it and now wrong, or only another wrong output
while read -r v; do cat "$t/part-$v/out"; [ -f "$t/part-$v/progs" ] || continue; w=; c=
  for f in "$t/part-$v"/out-*; do n=${f##*/out-}; cmp -s "$f" "$N/out-$n" && continue; if grep -q "^right $n$" "$N/progs"; then w="$w $n"; else c="$c $n"; fi; done
  echo "PART $v WRONG-NOW:$w | OTHER-OUTPUT:$c"; done < "$t/names"
echo "--- matrix"
python3 -B -I "$P/matrix.py" "$PWD/ob" "$PWD/on" "$RESULT" "$t" 9
echo; grep -aE '^(REGRESSED|CHANGED|COMPILES-NO-MORE)' "$RESULT/matrix.tsv" | cut -c1-260 | head -150
exit 0
