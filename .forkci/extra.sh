# Full outputs of the probes with both compilers, the candidates of the helper (debug build), nearest suites.
root=$PWD; P=$root/new/.forkci/probes; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export t root P RESULT
echo "--- outputs, side by side (| = different)"
side() { p=$1; [ -f "$P/$p/cmd" ] && return; for c in base new; do d=$t/$c-$p; cp -r "$P/$p" "$d"; (cd "$d" && VTMP=$d VCACHE=$d timeout 120 "$root/$c/v" run . > "$t/$p.$c.out" 2> "$t/$p.$c.err" < /dev/null; echo "rc=$?" >> "$t/$p.$c.out"); done
  { echo "== $p"; diff -y -W 150 -t "$t/$p.base.out" "$t/$p.new.out"; grep -aE 'error|panic|assert' "$t/$p.new.err" | head -5; } > "$t/$p.side"; }
export -f side; ls "$P" | xargs -P 4 -I{} bash -c 'side {}'; cat "$t"/*.side > "$RESULT/side.txt"; wc -l "$RESULT/side.txt"
cd new
if [ -n "${DBG:-1}" ]; then
echo "--- debug build"
cp vlib/v/transform/expr.v "$t/expr.v"
python3 - <<'PY'
p='vlib/v/transform/expr.v'; s=open(p).read()
a='	if node.kind == .call {\n		mut called := t.raw_generic_call_return_type(value_id, node)'
assert s.count(a)==1
s=s.replace(a,'''	dbg_g := t.raw_generic_call_return_type(value_id, node)
	dbg_d := t.raw_call_decl_return_type(value_id, node) or { u32(0) }
	eprintln('DBG ${t.cur_module}|${t.cur_fn_name} ${node.kind} typ=${flat.source_type_name(typ)} generic=${flat.source_type_name(dbg_g)} decl=${flat.source_type_name(dbg_d)} checker=${flat.source_type_name(t.raw_checker_node_type(id))}')
'''+a)
open(p,'w').write(s)
PY
./v -o "$t/vdbg" cmd/v > "$t/dbg.log" 2>&1 || tail -20 "$t/dbg.log"
cp "$t/expr.v" vlib/v/transform/expr.v
cp "$t/vdbg" ./vdbg 2>/dev/null
for p in c_body_both g_println g_var n_println n_var m_methods o_other q_sort i_module; do echo "== $p"; ./vdbg -no-parallel -nocache -o "$t/x.c" "$P/$p" 2>&1 | grep -a '^DBG' | grep -a 'main|\||m|' | sort | uniq -c | head -60; done > "$RESULT/dbg.txt"; rm -f vdbg; wc -l "$RESULT/dbg.txt"
fi
echo "--- suites"
one() { f=$1; VTMP=$t VCACHE=$t/c timeout 200 ./v "$f" > "$t/o.$$" 2>&1; r=$?; echo "rc=$r $f"; [ $r = 0 ] || { grep -aE 'error|assert|FAIL|Left|Right|panic' "$t/o.$$" | head -6 | cut -c1-220; }; }
export -f one
{ ls vlib/v/tests/aliases/*_test.v vlib/v/tests/builtin_strings_and_interpolation/*_test.v; ls vlib/v/tests/printing/*_test.v vlib/v/tests/options/*_test.v vlib/v/tests/builtin_maps/*_test.v vlib/v/tests/builtin_arrays/*_test.v 2>/dev/null; ls vlib/v/transform/*_test.v; } > "$t/list"
time timeout 1200 xargs -P 4 -I{} bash -c 'one {}' < "$t/list" > "$RESULT/suites.txt"; grep -c '^rc=0' "$RESULT/suites.txt"; grep -v '^rc=0' "$RESULT/suites.txt" | head -60
exit 0
