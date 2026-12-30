# 38908 v10, third request: the tests and the programs without one part of the patch, for the parts that are new and the ones that the programs need.
source new/.forkci/config; P=$PWD/new/.forkci/probes; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export t RESULT P root VTEST_HIDE_OK=1 VJOBS=4 VTEST_TIMEOUT=600
echo "--- optimised compilers, both in new/ so that they read the same vlib"
(cd base && "$BASEV" -cc gcc -cflags -O1 -o "$root/new/ob" cmd/v || echo BASE-O1-FAILED) & (cd new && "$NEWV" -cc gcc -cflags -O1 -o "$root/new/on" cmd/v || echo NEW-O1-FAILED) & wait
echo "--- the tests and the programs without a part of the patch, or with one more"
cat > "$t/part.py" <<'PYPART'
import sys
v = sys.argv[1]; M = 'vlib/v/transform/monomorphize.v'; L = 'vlib/v/transform/for.v'; T = 'vlib/v/transform/transform.v'; A = 'vlib/v/transform/array.v'; F = 'vlib/v/transform/fn.v'
def rep(a, b, f=M):
    s = open(f).read(); assert s.count(a) == 1, (s.count(a), a); open(f, 'w').write(s.replace(a, b))
RE = ('return t.receiver_elem_type_with_aliases(receiver, raw_elem)', 'return raw_elem', A)
CT = ("if node.kind == .ident && node.value.starts_with('__')\n", "if false && node.kind == .ident && node.value.starts_with('__')\n")
P = {
 'nothing': [],
 'condition': [('if t.generic_args_contain_alias(own_args, decl.module) {', 'if true || t.generic_args_contain_alias(own_args, decl.module) {')],
 'elements': [('|| t.normalize_type_alias_chain(raw_elem) != t.normalize_type_alias_chain(elem_type_id) {', '|| t.normalize_type_alias(raw_elem) != t.normalize_type_alias(elem_type_id) {', A)],
 'receiver-elem': [RE],
 'receiver-call': [('\tmut typ := t.generic_call_return_type_with_aliases(id, node)\n\tif typ == 0 { typ = t.array_literal', '\tmut typ := u32(0)\n\tif typ == 0 { typ = t.array_literal')],
 'receiver-kept': [("\tif fn_node.value in ['filter', 'map', 'any', 'all', 'count', 'sort', 'sorted'] {\n\t\tt.keep_receiver_elem_alias(fn_node, clean_base_type)\n\t}\n", '', F)],
 'receiver-replaced': [('\tif typ := t.replaced_alias_types[int(id)] { return typ }\n', '')],
 'receiver-unknown': [("\t\t\tif fn_node.value in ['filter', 'map', 'any', 'all', 'count', 'sort', 'sorted'] {\n\t\t\t\tt.keep_receiver_elem_alias(fn_node, base_type)\n\t\t\t}\n", '', F), ('\t\t\tif int(new_base) !in t.replaced_alias_types {\n\t\t\t\tt.keep_alias_of_replaced_node(base_id, new_base)\n\t\t\t}\n', '', F)],
 'receiver-lowered': [('\t\t\t\tif int(base_id) !in t.replaced_alias_types {\n\t\t\t\t\tt.keep_alias_of_replaced_node(lowered_base, base_id)\n\t\t\t\t}\n', '', F)],
 'mapped': [('if mapped_alias_type != 0 { t.keep_alias_type(result, array_of(mapped_alias_type)) }\n', '', A)],
 'mapped-before': [('mut mapped_alias_type := if keeps_alias { t.mapped_alias_type(mapped_source) } else { u32(0) }', 'mut mapped_alias_type := u32(0)', A)],
 'mapped-after': [('if keeps_alias && mapped_alias_type == 0 {', 'if false && keeps_alias && mapped_alias_type == 0 {', A)],
 'literal': [('if typ == 0 { typ = t.array_literal_type_with_aliases(id) }\n', '')],
 'variables': [('\ttyp = t.array_call_type_with_aliases(call, typ)\n\tif !t.generic', '\tif !t.generic')],
 'loops': [('\telem_type = t.loop_value_alias_type(elem_id, elem_type)\n', '\t_ = elem_id\n', L), ('raw_type := t.loop_value_alias_type(val_id, val_type)', 'raw_type := val_type', L), ('raw_type := t.loop_value_alias_type(key_id, value_type_type)', 'raw_type := value_type_type', L)],
 'operations': [('if node.kind == .infix && node.children_count == 2 {\n\t\treturn t.operation_type', 'if false && node.kind == .infix && node.children_count == 2 {\n\t\treturn t.operation_type')],
 'shifts': [('if is_shift { return if is_integer { typ } else { u32(0) } }', 'if is_shift { return 0 }')],
 'floats': [('is_float := is_float_type_name(target)', 'is_float := false')],
 'negated': [('if node.kind == .prefix && node.op in [.minus, .bit_not] {', 'if false && node.kind == .prefix && node.op in [.minus, .bit_not] {')],
 'keys-values': [("\t\t'keys', 'values' {\n\t\t\tcontainer :=", "\t\t'keys', 'values' {\n\t\t\tif true { return typ }\n\t\t\tcontainer :=")],
 'fixed-literal': [('if source.kind == .postfix && source.children_count > 0 {', 'if false && source.kind == .postfix && source.children_count > 0 {', A)],
 'fixed-temp': [('\t\tt.keep_alias_of_replaced_node(base_id, tmp)\n\t\tselector :=', '\t\tselector :=', F)],
 'fixed-view': [('\t\t\tt.keep_alias_of_replaced_node(base_id, tmp)\n\t\t\tmut children :=', '\t\t\tmut children :=', F)],
 'callback-temp': [CT],
 'only-replaced': [RE, CT],
 'replaced': [('if t.skip_generics || isnil(t.tc) || new_id == id { return }', 'if true || isnil(t.tc) || new_id == id { return }', A)],
 'replaced-ident-type': [('} else if t.a.nodes[id].kind == .ident {', '} else if false && t.a.nodes[id].kind == .ident {', A)],
 'replaced-in-sort': [('\t\tt.keep_alias_of_replaced_node(id, elem)\n', '', A), ('typ:            node.typ\n\t})\n\tt.keep_alias_of_replaced_node(id, copy_id)\n', 'typ:            node.typ\n\t})\n', A)],
 'sort-elements': [('\t\t\tt.keep_alias_type(cur, raw_elem_type_id)\n\t\t\tt.keep_alias_type(prev, raw_elem_type_id)\n', '', A)],
 'replaced-in-init': [('t.tc.note_generated_ownership_copy(id, copy_id)\n\t}\n\tt.keep_alias_of_replaced_node(id, copy_id)\n', 't.tc.note_generated_ownership_copy(id, copy_id)\n\t}\n', A)],
 'replaced-in-match': [('\tt.keep_alias_of_replaced_node(id, copied)\n', '', T)],
}
if v == 'names': print('\n'.join(P))
else:
    for r in P[v]: rep(*r)
PYPART
part() { v=$1; d=$t/part-$v; mkdir -p "$d/c"; cp -r new/cmd new/vlib new/thirdparty new/v.mod "$d/" 2>/dev/null; cd "$d" || return
  o=$d/out; { python3 -B -I "$t/part.py" "$v" && "$root/new/on" -g -o "$d/pv" cmd/v; } > "$d/b" 2>&1 || { { echo "PART $v BUILD-FAILED"; tail -5 "$d/b"; } > "$o"; cd "$root"; return; }
  : > "$o"
  for T in vlib/v/tests/generics/generic_receiver_method_alias_argument_test.v vlib/v/tests/generics/generics_method_on_receiver_aliases_types_test.v; do
    timeout 300 ./pv "$T" > "$d/l" 2>&1; echo "PART $v rc=$? $(basename "$T")" >> "$o"; grep -aE '> assert|error:' "$d/l" | head -4 | cut -c1-200 >> "$o"; done
  for p in "$P"/[abefnoq][0-9]*/; do n=$(basename "$p"); [ -f "$p/expect" ] && [ ! -f "$p/cmd" ] || continue
    cp -r "$p" "$d/pp-$n"; (cd "$d/pp-$n" && VTMP=$d/c VCACHE=$d/c timeout 60 "$d/pv" run . > "$d/out-$n" 2> /dev/null); cmp -s "$d/out-$n" "$p/expect" && echo "right $n" || echo "WRONG $n"; done > "$d/progs"
  cd "$root"; rm -r "$d/vlib" "$d/thirdparty" "$d/cmd"; }
export -f part; PARTS=${PARTS:-nothing receiver-elem callback-temp receiver-kept receiver-replaced receiver-unknown receiver-lowered receiver-call mapped mapped-before mapped-after literal variables loops operations floats}; python3 -B -I "$t/part.py" names > "$t/names"; [ -z "${PARTS:-}" ] || printf '%s\n' $PARTS > "$t/names"
xargs -P 4 -I{} bash -c 'part {}' < "$t/names"; N=$t/part-nothing; cat "$N/out"; [ ! -f "$N/progs" ] || echo "PART nothing programs: $(grep -c right "$N/progs") right, wrong: $(grep WRONG "$N/progs" | cut -d' ' -f2 | tr '\n' ' ')"
# the lines that differ from the ones with the full patch
grep -v '^nothing$' "$t/names" | while read -r v; do cat "$t/part-$v/out"; [ -f "$t/part-$v/progs" ] || continue
  for f in "$t/part-$v"/out-*; do n=${f##*/out-}; cmp -s "$f" "$N/out-$n" && continue; echo "PART $v $(grep " $n$" "$N/progs" | cut -d' ' -f1)->$(grep " $n$" "$t/part-$v/progs" | cut -d' ' -f1) $n: $(diff "$N/out-$n" "$f" | grep '^>' | head -4 | cut -c3-90 | tr '\n' ';')"; done; done
exit 0
