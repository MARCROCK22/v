# lambda-generic v4, second request: the tests and the programs without one part of the patch.
source new/.forkci/config; P=$PWD/new/.forkci/probes; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export t RESULT P root VTEST_HIDE_OK=1 VJOBS=4 VTEST_TIMEOUT=600
echo "--- optimised compilers, both in new/ so that they read the same vlib"
(cd base && "$BASEV" -cc gcc -cflags -O1 -o "$root/new/ob" cmd/v || echo BASE-O1-FAILED) & (cd new && "$NEWV" -cc gcc -cflags -O1 -o "$root/new/on" cmd/v || echo NEW-O1-FAILED) & wait
echo "--- the tests and the programs without a part of the patch, or with one more"
cat > "$t/part.py" <<'PYPART'
import sys
v = sys.argv[1]; M = 'vlib/v/transform/monomorphize.v'; L = 'vlib/v/transform/for.v'; T = 'vlib/v/transform/transform.v'; A = 'vlib/v/transform/array.v'; F = 'vlib/v/transform/fn.v'
def rep(a, b, f=M):
    s = open(f).read(); assert s.count(a) == 1, (s.count(a), a); open(f, 'w').write(s.replace(a, b))
C = 'vlib/v/types/checker.v'; CT = 'vlib/v/types/checker_tail.v'
CHILD = ('} else if child_names_differ {', '} else if false && child_names_differ {')
GUARD = ('\t\t\tt.bind_cloned_if_guard_values(child, mut outer)\n', '')
P = {
 'nothing': [],
 'only-the-checker': [CHILD, GUARD],
 'lambda-type': [('\t\t\telem := t.cloned_lambda_elem_type\n', '\t\t\telem := u32(0)\n')],
 'wait': [('if t.untyped_cloned_names.len == 0 { return false }', 'if true { return false }')],
 'hide': [('\t\touter << t.var_types[i]\n\t\tt.unset_var_type(name)\n', '')],
 'init': [("if child.kind != .field_init || child.value_text() != 'init' { return }", 'if true || child.kind != .field_init { return }')],
 'select': [("if i != 2 || node.value != 'recv' { return }", 'if true || i != 2 { return }')],
 'guard': [GUARD],
 'scope': [('\t\t\tif !is_param {\n\t\t\t\treturn\n\t\t\t}\n', '\t\t\t_ = is_param\n', CT)],
 'scope-of-v3': [('\t\t\tif !is_param {\n\t\t\t\treturn\n\t\t\t}\n', '\t\t\t_ = is_param\n\t\t\tif true { return }\n', CT)],
 'unknown-operand': [('.lambda_expr, .fn_literal] && !tc.uses_untyped_lambda_param(id) {', '.lambda_expr, .fn_literal] {', CT)],
 'own-method': [('if !tc.alias_declares_method(receiver_type, callee.value) {', 'if receiver_type is Array || true {', C)],
 'own-method-in-the-clone': [('if typ != array && t.declared_receiver_method(typ, callee.value) != none { return 0 }', 'if false { return 0 }')],
 'nested-call': [('\n\t\t|| tc.uses_untyped_lambda_param(id) {', ' {', CT)],
}
if v == 'names': print('\n'.join(P))
else:
    for r in P[v]: rep(*r)
PYPART
part() { v=$1; d=$t/part-$v; mkdir -p "$d/c"; cp -r new/cmd new/vlib new/thirdparty new/v.mod "$d/" 2>/dev/null; cd "$d" || return
  o=$d/out; { python3 -B -I "$t/part.py" "$v" && "$root/new/on" -g -o "$d/pv" cmd/v; } > "$d/b" 2>&1 || { { echo "PART $v BUILD-FAILED"; tail -5 "$d/b"; } > "$o"; cd "$root"; return; }
  : > "$o"
  for T in vlib/v/tests/generics/generic_function_bound_names_test.v vlib/v/tests/generics/generic_function_argument_inference_test.v; do
    timeout 300 ./pv "$T" > "$d/l" 2>&1; echo "PART $v rc=$? $(basename "$T")" >> "$o"; grep -aE '> assert|error:' "$d/l" | head -4 | cut -c1-200 >> "$o"; done
  for p in "$P"/[0-9Eacginoprv]*/; do n=$(basename "$p"); [ -f "$p/expect" ] && [ ! -f "$p/cmd" ] || continue
    cp -r "$p" "$d/pp-$n"; (cd "$d/pp-$n" && VTMP=$d/c VCACHE=$d/c timeout 60 "$d/pv" run . > "$d/out-$n" 2> /dev/null); cmp -s "$d/out-$n" "$p/expect" && echo "right $n" || echo "WRONG $n"; done > "$d/progs"
  cd "$root"; rm -r "$d/vlib" "$d/thirdparty" "$d/cmd"; }
export -f part; python3 -B -I "$t/part.py" names > "$t/names"; [ -z "${PARTS:-}" ] || printf '%s\n' $PARTS > "$t/names"
xargs -P 4 -I{} bash -c 'part {}' < "$t/names"; N=$t/part-nothing; cat "$N/out"; [ ! -f "$N/progs" ] || echo "PART nothing programs: $(grep -c right "$N/progs") right, wrong: $(grep WRONG "$N/progs" | cut -d' ' -f2 | tr '\n' ' ')"
# the lines that differ from the ones with the full patch
grep -v '^nothing$' "$t/names" | while read -r v; do cat "$t/part-$v/out"; [ -f "$t/part-$v/progs" ] || continue
  for f in "$t/part-$v"/out-*; do n=${f##*/out-}; cmp -s "$f" "$N/out-$n" && continue; echo "PART $v $(grep " $n$" "$N/progs" | cut -d' ' -f1)->$(grep " $n$" "$t/part-$v/progs" | cut -d' ' -f1) $n: $(diff "$N/out-$n" "$f" | grep '^>' | head -4 | cut -c3-90 | tr '\n' ';')"; done; done
exit 0
