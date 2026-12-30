# Experiment of the review: the reachability queue itself follows the operators, instead of a second walk.
p='vlib/v/markused/markused.v'; s=open(p).read()
def rep(a,b):
    global s
    assert s.count(a)==1,(s.count(a),a); s=s.replace(a,b)
rep("""			|| collector.comparison_operators_use_generics()
""","")
rep("""	for qi < queue.len || runtime_helpers_pending || pending_library_names.len > 0
		|| check_library_frontiers {
""","""	// Reachable without the operators below, which only decide about generics.
	mut program_used := map[string]bool{}
	mut operators_seeded := !collector.detect_generics
	for qi < queue.len || runtime_helpers_pending || pending_library_names.len > 0
		|| check_library_frontiers || !operators_seeded {
		if qi >= queue.len && !runtime_helpers_pending && pending_library_names.len == 0
			&& !check_library_frontiers {
			operators_seeded = true
			if !uses_generics && !collector.emitted_type_declarations_use_generics() {
				program_used = used.clone()
				for name, infos in fn_decl_lists {
					if (name.ends_with('.==') || name.ends_with('.<'))
						&& infos.any(!processed_nodes[int(it.node_id)]
						&& !markused_fn_decl_is_generic_template(a.node(it.node_id), a)) {
						enqueue(name, mut used, mut queue)
					}
				}
			}
			continue
		}
""")
rep("""	if trace_markused {
		eprintln('total_callees:')
""","""	if program_used.len > 0 {
		used = program_used.move()
	}
	if trace_markused {
		eprintln('total_callees:')
""")
open(p,'w').write(s)
