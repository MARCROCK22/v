# Experiment of the review: the reachability queue itself follows the operators, instead of a second walk.
p='vlib/v/markused/markused.v'; s=open(p).read()
def rep(a,b):
    global s
    assert s.count(a)==1,(s.count(a),a); s=s.replace(a,b)
rep("""	if collector.detect_generics && !uses_generics {
		uses_generics = collector.emitted_type_declarations_use_generics()
			|| collector.comparison_operators_use_generics()
	}
""","")
i=s.index('// comparison_operators_use_generics reports'); j=s.index('fn (c &CallCollector) parsed_type_uses_concrete_generics('); s=s[:i]+s[j:]
rep("""	for qi < queue.len || runtime_helpers_pending || pending_library_names.len > 0
		|| check_library_frontiers {
""","""	// What the program reaches without the operators below, which only decide about generics.
	mut program_used := map[string]bool{}
	mut operators_seeded := !collector.detect_generics
	mut op_sw := time.new_stopwatch()
	mut op_queue := -1
	for qi < queue.len || runtime_helpers_pending || pending_library_names.len > 0
		|| check_library_frontiers || !operators_seeded {
		if qi >= queue.len && !runtime_helpers_pending && pending_library_names.len == 0
			&& !check_library_frontiers {
			operators_seeded = true
			if !uses_generics {
				uses_generics = collector.emitted_type_declarations_use_generics()
			}
			if !uses_generics && os.getenv('V_NO_OPWALK') == '' {
				op_sw.restart()
				op_queue = queue.len
				for name, infos in fn_decl_lists {
					if (name.ends_with('.==') || name.ends_with('.<'))
						&& infos.any(!processed_nodes[int(it.node_id)]
						&& !markused_fn_decl_is_generic_template(a.node(it.node_id), a)) {
						if program_used.len == 0 {
							program_used = used.clone()
						}
						enqueue(name, mut used, mut queue)
					}
				}
			}
			continue
		}
""")
rep("""	if trace_markused {
		eprintln('total_callees:')
""","""	if op_queue >= 0 {
		eprintln('OPWALK ' + uses_generics.str() + ' queued=' + (queue.len - op_queue).str() + ' us=' + op_sw.elapsed().microseconds().str())
	}
	if program_used.len > 0 {
		used = program_used.move()
	}
	if trace_markused {
		eprintln('total_callees:')
""")
open(p,'w').write(s)
