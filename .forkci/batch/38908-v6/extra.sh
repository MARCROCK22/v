# 38908 v6: near tests, single lines, parts, self-build, the matrix of alias kinds and expressions, C of existing programs.
source new/.forkci/config; P=$PWD/new/.forkci/probes; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export t RESULT P root VTEST_HIDE_OK=1 VJOBS=4 VTEST_TIMEOUT=600
echo "--- optimised compilers, both in new/ so that they read the same vlib"
(cd base && "$BASEV" -cc gcc -cflags -O1 -o "$root/new/ob" cmd/v || echo BASE-O1-FAILED) & (cd new && "$NEWV" -cc gcc -cflags -O1 -o "$root/new/on" cmd/v || echo NEW-O1-FAILED) & wait
echo "--- near tests"
: > "$t/failed"
(cd new && VTEST_FAILED_LIST=$t/failed timeout 1500 ./on -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$t/failed" | while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && timeout 600 ./on -silent test "$f") > "$t/n.log" 2>&1; rn=$?; rb=absent; [ ! -f "base/$f" ] || { (cd base && timeout 600 "$BASEV" -silent test "$f") > /dev/null 2>&1; rb=$?; }
  echo "NEAR-FAIL new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$t/n.log" | head -5 | cut -c1-220; done
echo "--- the lines of the programs that are not right as a whole, each alone"
(cd new && LINES_LIMIT=300 python3 -B -I "$P/lines5.py" "$PWD/ob" "$PWD/on" "$t" "$P"/[noqs][0-9]*/)
echo "--- the tests and the programs without a part of the patch, or with one more"
cat > "$t/part.py" <<'PYPART'
import sys
v = sys.argv[1]; M = 'vlib/v/transform/monomorphize.v'; T = 'vlib/v/transform/transform.v'; A = 'vlib/v/transform/array.v'
def rep(a, b, f=M):
    s = open(f).read(); assert s.count(a) == 1, (s.count(a), a); open(f, 'w').write(s.replace(a, b))
P = {
 'nothing': [],
 'condition': [('if t.generic_args_contain_alias(own_args, decl.module) {', 'if true || t.generic_args_contain_alias(own_args, decl.module) {')],
 'kept-list': [('if call.call_type_args().len > 0 { return call.call_type_args().clone() }', 'if call.call_type_args().len > 0 { return []u32{} }')],
 'before-branches': [('if call_type_args.len > 0 {\n\t\t\t\t\tt.set_node', 'if false && call_type_args.len > 0 {\n\t\t\t\t\tt.set_node', T)],
 'elements': [('|| t.normalize_type_alias_chain(raw_elem) != t.normalize_type_alias_chain(elem_type_id) {', '|| t.normalize_type_alias(raw_elem) != t.normalize_type_alias(elem_type_id) {', A)],
 'passed-deref': [('if node.kind == .prefix && node.op == .mul {\n\t\tpointer := t.arg', 'if false && node.kind == .prefix && node.op == .mul {\n\t\tpointer := t.arg')],
 'passed-or': [('if node.kind in [.or_expr, .postfix] {\n\t\treturn t.optional_base_type(t.arg', 'if false && node.kind in [.or_expr, .postfix] {\n\t\treturn t.optional_base_type(t.arg')],
 'passed-branch': [('if tails.len == 0 || tails[0] == id { return 0 }\n\treturn t.argument_type', 'if true || tails[0] == id { return 0 }\n\treturn t.argument_type')],
 'variadic': [('inferred_arg_type := t.argument_type_with_aliases(value_id, t.cur_module)', 'inferred_arg_type := t.generic_call_arg_type_for_inference(value_id)')],
 # not in the patch anymore, back again: is there a call in generic code that needs it?
 'plus-implicit': [('mut arg_type := t.generic_call_arg_type_for_inference(clone_arg_id)', 'mut arg_type := t.argument_type_with_aliases(clone_arg_id, t.cur_module)'),
                   ('arg_type = t.generic_inference_alias_target(arg_type, t.cur_module)', 'arg_type = t.generic_composite_inference_alias_type(arg_type, t.cur_module)')],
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
export -f part; python3 -B -I "$t/part.py" names > "$t/names"; [ -z "${PARTS:-}" ] || printf '%s\n' $PARTS > "$t/names"
xargs -P 4 -I{} bash -c 'part {}' < "$t/names"; N=$t/part-nothing; cat "$N/out"; [ ! -f "$N/progs" ] || echo "PART nothing programs: $(grep -c right "$N/progs") right, wrong: $(grep WRONG "$N/progs" | cut -d' ' -f2 | tr '\n' ' ')"
# the lines that differ from the ones with the full patch
grep -v '^nothing$' "$t/names" | while read -r v; do cat "$t/part-$v/out"; [ -f "$t/part-$v/progs" ] || continue
  for f in "$t/part-$v"/out-*; do n=${f##*/out-}; cmp -s "$f" "$N/out-$n" && continue; echo "PART $v $(grep " $n$" "$N/progs" | cut -d' ' -f1)->$(grep " $n$" "$t/part-$v/progs" | cut -d' ' -f1) $n: $(diff "$N/out-$n" "$f" | grep '^>' | head -4 | cut -c3-90 | tr '\n' ';')"; done; done
echo "--- self-build"
(cd new && ./on -o v2 cmd/v && ./v2 run examples/hello_world.v && ./v2 -o v3 cmd/v && ./v3 run examples/hello_world.v && echo "SELFBUILD ok" || echo "SELFBUILD FAILED"; rm -f v2 v3)
echo "--- matrix"
(cd new && python3 -B -I "$P/matrix.py" "$PWD/ob" "$PWD/on" "$RESULT" "$t" 10)
echo; cut -f1 "$RESULT/matrix.tsv" | sort | uniq -c; grep -aE '^(REGRESSED|CHANGED|COMPILES-NO-MORE)' "$RESULT/matrix.tsv" | cut -c1-260 | head -200
echo "--- C of existing programs with both compilers"
cd new
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/w/$k; mkdir -p "$d/b" "$d/n" "$RESULT/cdiff"
  VTMP=$d/b VCACHE=$d/b timeout 170 ./ob -no-parallel -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1; r1=$?; VTMP=$d/n VCACHE=$d/n timeout 170 ./on -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
  for x in b n; do [ -f "$d/$x.c" ] && sed -i -E 's/V [0-9.]+ [0-9a-f]{7,}[^"]*//; s#/(ob|on)"#/v"#g; s/\b[0-9a-f]{7,40}\b/HASH/g' "$d/$x.c"; done
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC; if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/b.c" "$d/n.c"; then r=DIFFERENT-C; diff "$d/b.c" "$d/n.c" | head -120 > "$RESULT/cdiff/$k.diff"; fi
  echo "$r rc=$r1/$r2 $f"; rm -f "$d/b.c" "$d/n.c"; }
export -f one; { echo cmd/v; ls vlib/v/tests/generics/*_test.v vlib/v/tests/aliases/*_test.v vlib/v/tests/builtin_arrays/*_test.v; find vlib/datatypes vlib/arrays vlib/orm vlib/veb -name '*_test.v' | grep -v testdata; } > "$t/list"
timeout 300 xargs -P 4 -I{} bash -c 'one {}' < "$t/list" | sort > "$RESULT/cdiff.txt"; echo "programs $(wc -l < "$t/list") done $(wc -l < "$RESULT/cdiff.txt")"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c; grep -v '^same' "$RESULT/cdiff.txt" | head -40
exit 0
