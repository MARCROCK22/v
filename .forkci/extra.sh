# Variant of the pull request: the search for a captured argument also enters literals. Runs the same programs.
cd new && cp vlib/v/transform/monomorphize.v /tmp/m.v && python3 - <<'P' || exit 1
p='vlib/v/transform/monomorphize.v'; s=open(p).read()
a="""		arg := t.node_value(t.unwrap_parens(t.child(node, i)))
		if arg.kind == .ident && !arg.is_mut && t.pointer_value_rvalues[arg.value] {
			return true
		}
	}
	return false
}
"""
b="""		if t.generic_arg_reads_storage(t.child(node, i)) { return true }
	}
	return false
}

fn (t &Transformer) generic_arg_reads_storage(id NodeId) bool {
	arg := t.node_value(t.unwrap_parens(id))
	if arg.kind == .ident { return !arg.is_mut && t.pointer_value_rvalues[arg.value] }
	if arg.kind in [.array_literal, .map_init, .postfix] {
		for i in 0 .. arg.children_count {
			if t.generic_arg_reads_storage(t.child(arg, i)) { return true }
		}
	}
	return false
}
"""
assert s.count(a)==1; open(p,'w').write(s.replace(a,b))
P
"$NEWV" -o vvar cmd/v || exit 1
for p in .forkci/probes/*/; do n=$(basename $p); d=$(mktemp -d); cp -r $p/. $d/; echo "== $n"
  (cd $d && VTMP=$d VCACHE=$d/c timeout 120 "$OLDPWD/vvar" run main.v 2>&1 | head -c 700; echo "rc=${PIPESTATUS[0]}"); done
cp /tmp/m.v vlib/v/transform/monomorphize.v
