# parts6.py lock | nodispatch | nofix | noas : takes one part of 36118-v6 away in the current checkout.
#   lock: the `main.` that resolve_interface_pattern keeps (gives v5 for this part)   nodispatch: the lookup in the dispatch table
#   nofix: the two parts that are new in v6, implicit `str` and names of variants (gives v4)   noas: `as` in subst_node_source_value
import sys
TR, IF, TS, MO = 'vlib/v/transform/transform.v', 'vlib/v/gen/c/interface.v', 'vlib/v/types/checker_tail_stmt.v', 'vlib/v/transform/monomorphize.v'
M = {
 'lock': [(TR, '			return if source_type_syntax(candidate_source_id_3).main_fragment() {\n', '			return if subject_type_id == 0 {\n')],
 'nodispatch': [(IF, '	if unlocked_id != pattern_key_id {\n', '	if unlocked_id != pattern_key_id && iface_id == 0 {\n')],
 'nofix': [(TR, '	return source_type_syntax(syntax.main_unlocked()).unqualified()\n', '	return syntax.unqualified()\n'),
           (TS, '		if unlocked_id != clean_id {\n', '		if unlocked_id != clean_id && clean_id == 0 {\n')],
 'noas': [(MO, '		.is_expr, .as_expr {\n', '		.is_expr {\n'),
          (MO, '		.array_init, .map_init, .struct_init, .assoc, .cast_expr, .offsetof_expr {\n', '		.array_init, .map_init, .struct_init, .assoc, .cast_expr, .as_expr, .offsetof_expr {\n')],
}
for f, a, b in M[sys.argv[1]]:
    s = open(f, newline='').read()
    if s.count(a) != 1: sys.exit(f'{sys.argv[1]}: found {s.count(a)} times in {f}')
    open(f, 'w', newline='').write(s.replace(a, b)); print(sys.argv[1], f)
