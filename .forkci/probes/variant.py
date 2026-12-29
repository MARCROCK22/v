# variant.py <markused.v> <name> [output] : rewrites the file into one variant of the patch (a mutant, or the proposed fixes).
import sys
path, name = sys.argv[1:3]
s = open(path).read()
def rep(old, new, n=1):
    global s
    assert s.count(old) == n, (name, s.count(old), old)
    s = s.replace(old, new)
if name == 'no_toplevel_loop':
    rep("if child.kind == .comptime_for && collector.detect_generics {", "if false && child.kind == .comptime_for {")
elif name == 'no_loop_node':
    rep("\tif node.kind == .comptime_for {\n\t\treturn true", "\tif false && node.kind == .comptime_for {\n\t\treturn true")
elif name == 'no_default_marker':
    rep("if c.detect_generics && c.node_tree_uses_generics(c.a.child(field, 0), info.module, imports) {", "if false && c.detect_generics {")
elif name == 'no_receiver_struct':
    rep(".index, .struct_init, .array_init]", ".index, .array_init]", 2)
elif name == 'no_receiver_array':
    rep(".index, .struct_init, .array_init]", ".index, .struct_init]", 2)
elif name == 'fixed':
    # 1. scripts: ask the collected calls for the marker too
    rep("""			if collector.detect_generics && !uses_generics
				&& collector.node_tree_uses_generics(child_id, module_name, file_imports) {""", """			if collector.detect_generics && !uses_generics && (generic_default_marker in calls
				|| collector.node_tree_uses_generics(child_id, module_name, file_imports)) {""")
    # 2. defaults: use what the walk itself finds (generic function values, inferred struct arguments)
    rep("						c.collect_calls(explicit_field, info.module, imports, '', u32(0), mut calls)\n",
        "						c.collect_default_calls(explicit_field, info.module, imports, mut calls)\n")
    rep("		c.collect_calls(field, info.module, imports, '', u32(0), mut calls)\n		active_defaults.delete(active_key)\n",
        "		c.collect_default_calls(field, info.module, imports, mut calls)\n		active_defaults.delete(active_key)\n")
    rep("fn (c &CallCollector) collect_struct_default_calls_from_info_guarded(", """fn (c &CallCollector) collect_default_calls(node &flat.Node, cur_module string, imports map[string]string, mut calls []string) {
	if !c.detect_generics {
		c.collect_calls(node, cur_module, imports, '', u32(0), mut calls)
	} else if c.collect_calls_with_generic_usage(node, cur_module, imports, '', u32(0), mut calls) {
		calls << generic_default_marker
	}
}

fn (c &CallCollector) collect_struct_default_calls_from_info_guarded(""")
    # 3. callees that are not a plain selector: `(Hold{}.cb)()`, `Hold{}.cbs[0]()`
    rep("	if c.expr_contains_call(callee_id) {\n		return callee_id\n", "	if c.expr_contains_call(callee_id) || c.expr_contains_literal(callee_id) {\n		return callee_id\n")
    rep("fn (c &CallCollector) expr_contains_call(id flat.NodeId) bool {", """fn (c &CallCollector) expr_contains_literal(id flat.NodeId) bool {
	mut stack := MarkusedNodeStack{ nodes: [id], size: 1 }
	for stack.size > 0 {
		node := c.a.node(stack.pop())
		if node.kind in [.struct_init, .array_init] {
			return true
		}
		for i in 0 .. node.children_count {
			child_id := c.a.child(node, i)
			if int(child_id) >= 0 {
				stack.push(child_id)
			}
		}
	}
	return false
}

fn (c &CallCollector) expr_contains_call(id flat.NodeId) bool {""")
    # 4. a marker whose last segment is no function name
    rep("'@markused.generic_default'", "'@markused.generic_default:'")
else:
    sys.exit('unknown variant')
open(sys.argv[3] if len(sys.argv) > 3 else path, 'w').write(s)
