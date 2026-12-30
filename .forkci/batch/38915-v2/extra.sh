# 38915 v2 (with 38908 v4): tests near the change, each printed line of the new programs alone, and a debug build for e35.
source new/.forkci/config; P=$PWD/new/.forkci/probes; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export VTEST_HIDE_OK=1 VJOBS=4 VTEST_TIMEOUT=600
echo "--- optimised compilers, both in new/ so that they read the same vlib"
(cd base && "$BASEV" -cc gcc -cflags -O1 -o "$root/new/ob" cmd/v || echo BASE-O1-FAILED) & (cd new && "$NEWV" -cc gcc -cflags -O1 -o "$root/new/on" cmd/v || echo NEW-O1-FAILED) & wait
echo "--- each line of the programs alone"
(cd new && python3 -B -I "$P/lines.py" "$PWD/ob" "$PWD/on" "$t" "$P"/n[0-9]*/ "$P"/f0*/)
echo "--- e35: where does the embedded field get lost"
mkdir -p "$t/dbg"; cp -r new/cmd new/vlib new/thirdparty new/v.mod "$t/dbg/"; cd "$t/dbg"
cat > "$t/dbg.py" <<'PY'
p = 'vlib/v/flat/flat.v'; s = open(p).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (s.count(a), a)
    s = s.replace(a, b)
rep('import v.workers\n', 'import v.workers\nimport os\n')
rep('pub fn (mut a FlatAst) add_node(node Node) NodeId {\n', 'pub fn (mut a FlatAst) add_node(node Node) NodeId {\n\ta.dbg_call("add", a.nodes.len, node)\n')
rep('pub fn (mut a FlatAst) set_node(id NodeId, node Node) {\n', 'pub fn (mut a FlatAst) set_node(id NodeId, node Node) {\n\ta.dbg_call("set", int(id), node)\n')
s += '''
const dbg_fn = os.getenv('DBG_FN')

fn (a &FlatAst) dbg_names(id int) bool {
	if id < 0 || id >= a.nodes.len { return false }
	n := a.nodes[id]
	if n.value_text().contains(dbg_fn) { return true }
	return n.kind in [.index, .selector, .paren] && n.children_count > 0
		&& a.dbg_names(int(a.children[int(n.children_start)]))
}

pub fn (a &FlatAst) dbg_call(what string, id int, node Node) {
	if dbg_fn == '' || node.kind != .call || node.children_count == 0 { return }
	start := int(node.children_start)
	if start < 0 || start + int(node.children_count) > a.children.len || !a.dbg_names(int(a.children[start])) { return }
	eprintln('DBG ${what} ${id} typ=${source_type_name(node.typ)}')
	for i in 0 .. int(node.children_count) { a.dbg_tree(int(a.children[start + i]), 1) }
	if what != 'gen' { print_backtrace() }
}

fn (a &FlatAst) dbg_tree(id int, depth int) {
	if id < 0 || id >= a.nodes.len || depth > 8 { return }
	n := a.nodes[id]
	eprintln('DBG ' + '  '.repeat(depth) + '${id} ${n.kind} `${n.value_text()}` typ=${source_type_name(n.typ)} op=${n.op} mut=${n.is_mut} params=${n.generic_params()}')
	for i in 0 .. int(n.children_count) { a.dbg_tree(int(a.children[int(n.children_start) + i]), depth + 1) }
}
'''
open(p, 'w').write(s)
p = 'vlib/v/gen/c/fn.v'; s = open(p).read()
rep('fn (mut g FlatGen) gen_call(id flat.NodeId, node &flat.Node) {\n', 'fn (mut g FlatGen) gen_call(id flat.NodeId, node &flat.Node) {\n\tg.a.dbg_call("gen", int(id), *node)\n')
open(p, 'w').write(s)
PY
python3 "$t/dbg.py" && "$root/new/on" -g -cc gcc -o "$t/dbg/pv" cmd/v > "$t/dbg.log" 2>&1 || { echo DEBUG-BUILD-FAILED; tail -15 "$t/dbg.log"; }
for v in smart plain; do
  { printf 'struct Holder[T] {\n\tvalue T\n}\n\nfn (h Holder[T]) names35[U](_ U) string {\n\treturn T.name + U.name\n}\n\nstruct Outer {\n\tHolder[string]\n}\n\nstruct Other {}\n\ntype Any = Other | Outer\n\nfn main() {\n'
    if [ $v = smart ]; then printf '\ta := Any(Outer{})\n\tif a is Outer {\n\t\tprintln(a.names35[int](1))\n\t}\n}\n'; else printf '\ta := Outer{}\n\tprintln(a.names35[int](1))\n}\n'; fi; } > "$t/$v.v"
  DBG_FN=names35 timeout 120 ./pv -no-parallel -nocache -o "$t/$v.c" "$t/$v.v" > "$RESULT/e35-$v.txt" 2>&1; echo "== $v rc=$? $(grep -c DBG "$RESULT/e35-$v.txt") lines"; grep -n 'names35' "$t/$v.c" | tail -3
  grep -aE '^DBG|transform__|c__|flat__|monomorph|\.v:[0-9]+' "$RESULT/e35-$v.txt" | grep -v 'print_backtrace\|dbg_call' | cut -c1-230 | head -170
done
cd "$root"
echo "--- near tests"
: > "$t/failed"
(cd new && VTEST_FAILED_LIST=$t/failed timeout 1700 ./on -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$t/failed" | while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && timeout 600 ./on -silent test "$f") > "$t/n.log" 2>&1; rn=$?; rb=absent; [ ! -f "base/$f" ] || { (cd base && timeout 600 "$BASEV" -silent test "$f") > /dev/null 2>&1; rb=$?; }
  echo "NEAR-FAIL new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$t/n.log" | head -5 | cut -c1-220; done
exit 0
