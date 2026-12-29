p='vlib/v/markused/markused.v'; s=open(p).read()
def rep(a,b):
    global s
    assert s.count(a)==1,(s.count(a),a); s=s.replace(a,b)
rep("""		uses_generics = collector.emitted_type_declarations_use_generics()
			|| collector.comparison_operators_use_generics()
""","""		uses_generics = collector.emitted_type_declarations_use_generics()
		eprintln('OPEMIT ' + uses_generics.str())
		if !uses_generics && os.getenv('V_NO_OPWALK') == '' {
			op_sw := time.new_stopwatch()
			uses_generics = collector.comparison_operators_use_generics(processed_nodes)
			eprintln('OPWALK ' + uses_generics.str() + ' us=' + op_sw.elapsed().microseconds().str())
		}
""")
rep("fn (c &CallCollector) comparison_operators_use_generics() bool {\n","fn (c &CallCollector) comparison_operators_use_generics(processed []bool) bool {\n\tmut from := map[int]string{}\n\tmut walked := 0\n\tmut already := 0\n")
rep("""			seen[int(info.node_id)] = true
			pending << info
""","""			seen[int(info.node_id)] = true
			from[int(info.node_id)] = name
			pending << info
""")
rep("""		if body.uses_generics { return true }
""","""		walked++
		if processed[int(info.node_id)] { already++ }
		if body.uses_generics {
			eprintln('OPFOUND ' + info.module + ' ' + node.value + ' via ' + from[int(info.node_id)])
			return true
		}
""")
rep("""				seen[int(callee_info.node_id)] = true
				pending << callee_info
			}
		}
	}
	return false
""","""				seen[int(callee_info.node_id)] = true
				from[int(callee_info.node_id)] = from[int(info.node_id)] + ' > ' + callee
				pending << callee_info
			}
		}
	}
	eprintln('OPCOUNT walked=' + walked.str() + ' already=' + already.str())
	return false
""")
if '\nimport os\n' not in s: rep('\nimport time\n','\nimport os\nimport time\n')
open(p,'w').write(s)
