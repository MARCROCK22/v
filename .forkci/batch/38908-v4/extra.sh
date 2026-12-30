# 38908 v4: tests near the change, the test without each part of the patch, a matrix of alias kinds and expressions, cost.
source new/.forkci/config; P=$PWD/new/.forkci/probes; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export t RESULT P root VTEST_HIDE_OK=1 VJOBS=4 VTEST_TIMEOUT=600
echo "--- optimised compilers, both in new/ so that they read the same vlib"
(cd base && "$BASEV" -cc gcc -cflags -O1 -o "$root/new/ob" cmd/v || echo BASE-O1-FAILED) & (cd new && "$NEWV" -cc gcc -cflags -O1 -o "$root/new/on" cmd/v || echo NEW-O1-FAILED) & wait
echo "--- near tests"
: > "$t/failed"
(cd new && VTEST_FAILED_LIST=$t/failed timeout 1500 ./on -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$t/failed" | while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && timeout 600 ./on -silent test "$f") > "$t/n.log" 2>&1; rn=$?; rb=absent; [ ! -f "base/$f" ] || { (cd base && timeout 600 "$BASEV" -silent test "$f") > /dev/null 2>&1; rb=$?; }
  echo "NEAR-FAIL new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$t/n.log" | head -5 | cut -c1-220; done
echo "--- the test and the programs without each part (four copies at the same time)"
cat > "$t/part.py" <<'PY'
import sys
f, v = sys.argv[1:]; s = open(f).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (s.count(a), a)
    s = s.replace(a, b)
if v == 'own-args': rep('decl GenericFnDecl, args []u32) {\n\tif !t.generic_decl_is_receiver_method(decl.node) {', 'decl GenericFnDecl, args []u32) {\n\tif true || !t.generic_decl_is_receiver_method(decl.node) {')
if v == 'condition': rep('if t.generic_args_contain_alias(own_args, decl.module) {', 'if true || t.generic_args_contain_alias(own_args, decl.module) {')
if v == 'checked': rep('if inferred == 0 || isnil(t.tc) || t.cloning_generic_fn_depth > 0 { return inferred }', 'if true || inferred == 0 { return inferred }')
if v == 'chain': rep('|| t.normalize_type_alias_chain(checked_id) != t.normalize_type_alias_chain(inferred) {', '|| t.normalize_type_alias(checked_id) != t.normalize_type_alias(inferred) {')
if v == 'call': rep('if t.generic_type_text_contains_alias(concrete_ret_id, call_module) {', 'if false && t.generic_type_text_contains_alias(concrete_ret_id, call_module) {')
if v == 'structure': rep('if target := t.alias_structure_for_param(param, arg) {', 'if target := t.alias_structure_for_param(param, u32(0)) {')
if v == 'range': rep("base_type_id = t.inference_alias_structure(base_type_id, t.node_module_or(int(id),\n\t\t\tt.cur_module)) or { base_type_id }", "base_type_id = base_type_id + 0")
if v == 'field-chain': rep('lookup_type := t.trim_pointer_type(t.normalize_type_alias_chain(base_type))', 'lookup_type := t.trim_pointer_type(t.normalize_type_alias(base_type))')
if v == 'composite': rep('composite_id := t.inference_alias_structure(typ_id, module_name) or { typ_id }', 'composite_id := typ_id')
if v == 'cloned': rep('arg_type = t.generic_composite_inference_alias_type(arg_type, t.cur_module)', 'arg_type = t.generic_inference_alias_target(arg_type, t.cur_module)')
open(f, 'w').write(s)
PY
part() { v=$1; d=$t/part-$v; mkdir -p "$d"; cp -r new/cmd new/vlib new/thirdparty new/v.mod "$d/" 2>/dev/null; cd "$d" || return
  o=$d/out; { python3 "$t/part.py" vlib/v/transform/monomorphize.v "$v" && "$root/new/on" -g -o "$d/pv" cmd/v; } > "$d/b" 2>&1 || { { echo "PART $v BUILD-FAILED"; tail -5 "$d/b"; } > "$o"; return; }
  : > "$o"
  for T in vlib/v/tests/generics/generic_receiver_method_alias_argument_test.v vlib/v/tests/generics/generics_method_on_receiver_aliases_types_test.v vlib/v/transform/monomorphize_test.v; do
    timeout 300 ./pv "$T" > "$d/l" 2>&1; echo "PART $v rc=$? $(basename "$T")" >> "$o"; grep -aE 'assert|error:|FAIL' "$d/l" | head -4 | cut -c1-200 >> "$o"; done
  for p in "$P"/*/; do n=$(basename "$p"); case $n in pm1_*|k_*) continue;; esac; [ -f "$p/expect" ] && [ ! -f "$p/cmd" ] || continue; cp -r "$p" "$d/pp-$n"; (cd "$d/pp-$n" && timeout 60 "$d/pv" run . > ../o1 2> /dev/null); cmp -s "$d/o1" "$p/expect" && r=right || r=WRONG; echo "$r $n"; done > "$d/progs"
  echo "PART $v programs: $(grep -c right "$d/progs") right, wrong: $(grep WRONG "$d/progs" | cut -d' ' -f2 | tr '\n' ' ')" >> "$o"; cd "$root"; rm -r "$d/vlib" "$d/thirdparty" "$d/cmd"; }
export -f part; printf '%s\n' nothing own-args condition checked chain call structure range field-chain composite cloned | xargs -P 4 -I{} bash -c 'part {}'
cat "$t"/part-nothing/out; for v in own-args condition checked chain call structure range field-chain composite cloned; do cat "$t/part-$v/out"; done
echo "--- each line of the programs alone"
(cd new && python3 -B -I "$P/lines.py" "$PWD/ob" "$PWD/on" "$t" "$P"/n[0-9]*/)
echo "--- cost, ms: median and minimum of 7"
cd new; ms() { local a=$(date +%s%N); "$@" > /dev/null 2>&1; echo $(( ($(date +%s%N) - a) / 1000000 )); }; med() { sort -n | awk '{a[NR]=$1} END {print a[int((NR+1)/2)], "min", a[1]}'; }
for f in cmd/v vlib/x/json2/tests/json2_test.v; do : > "$t/tb"; : > "$t/tn"; for i in 1 2 3 4 5 6 7; do ms ./ob -nocache -o "$t/o.c" "$f" >> "$t/tb"; ms ./on -nocache -o "$t/o.c" "$f" >> "$t/tn"; done; echo "TIME $f base $(med < "$t/tb") new $(med < "$t/tn")"; done
echo "--- C of existing programs with both compilers"
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/w/$k; mkdir -p "$d/b" "$d/n" "$RESULT/cdiff"
  VTMP=$d/b VCACHE=$d/b timeout 170 ./ob -no-parallel -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1; r1=$?; VTMP=$d/n VCACHE=$d/n timeout 170 ./on -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
  for x in b n; do [ -f "$d/$x.c" ] && sed -i -E 's/V [0-9.]+ [0-9a-f]{7,}[^"]*//; s#/(ob|on)"#/v"#g; s/\b[0-9a-f]{7,40}\b/HASH/g' "$d/$x.c"; done
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC; if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/b.c" "$d/n.c"; then r=DIFFERENT-C; diff "$d/b.c" "$d/n.c" | head -120 > "$RESULT/cdiff/$k.diff"; fi
  echo "$r rc=$r1/$r2 $f"; rm -f "$d/b.c" "$d/n.c"; }
export -f one; { echo cmd/v; ls vlib/v/tests/generics/*_test.v vlib/v/tests/aliases/*_test.v; find vlib/arrays vlib/maps vlib/datatypes vlib/x/json2 vlib/orm vlib/veb -name '*_test.v' | grep -v testdata; } > "$t/list"
timeout 240 xargs -P 4 -I{} bash -c 'one {}' < "$t/list" | sort > "$RESULT/cdiff.txt"; echo "programs $(wc -l < "$t/list") done $(wc -l < "$RESULT/cdiff.txt")"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c; grep -v '^same' "$RESULT/cdiff.txt" | head -40
echo "--- matrix"
python3 -B -I "$P/matrix.py" "$PWD/ob" "$PWD/on" "$RESULT" "$t" 9
echo; grep -aE '^(REGRESSED|CHANGED|COMPILES-NO-MORE)' "$RESULT/matrix.tsv" | cut -c1-260 | head -150
exit 0
