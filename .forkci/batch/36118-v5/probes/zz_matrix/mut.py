# mut.py <name> : undoes one part of the patch in ./vlib (run in the patched checkout). Without a name: the list.
import sys
M = 'vlib/v/transform/monomorphize.v'; S = 'vlib/v/transform/sum.v'; K = 'vlib/v/types/checker_tail_stmt.v'
MUT = {
 'a_cgen_unlocked': ('vlib/v/gen/c/interface.v', '	if unlocked_id != pattern_key_id {', '	if false && unlocked_id != pattern_key_id {'),
 'b_field_type': ('vlib/v/gen/c/stmt.v', "	typ := g.tc.struct_field_type(owner_id, field_name) or { return none }\n	if typ !is types.Unknown && typ !is types.Void {\n		return typ\n", "	raw_source_id := g.tc.struct_field_type_name(owner_id, field_name) or { return none }\n	typ := g.tc.parse_type(raw_source_id)\n	if typ !is types.Unknown && typ !is types.Void {\n		return *typ\n"),
 'c_match': (M, 'if node.kind == .match_branch && i < t.count_conds(node) {', 'if false && node.kind == .match_branch && i < t.count_conds(node) {'),
 'd1_is_lock': (M, "				locked := t.lock_colliding_main_substitution_type_text(source, substituted, t.cur_module, t.active_generic_params)\n				t.resolve_substituted_type_text(locked)", "				locked := if node.kind == .is_expr { substituted } else { t.lock_colliding_main_substitution_type_text(source, substituted, t.cur_module, t.active_generic_params) }\n				t.resolve_substituted_type_text(locked)"),
 'd2_as_lock': (M, "				locked := t.lock_colliding_main_substitution_type_text(source, substituted, t.cur_module, t.active_generic_params)\n				t.resolve_substituted_type_text(locked)", "				locked := if node.kind == .as_expr { substituted } else { t.lock_colliding_main_substitution_type_text(source, substituted, t.cur_module, t.active_generic_params) }\n				t.resolve_substituted_type_text(locked)"),
 'd3_unchanged': (M, "			return if substituted == source {\n				source", "			return if substituted == source {\n				if node.kind in [.is_expr, .as_expr] { t.resolve_substituted_type_text(source) } else { source }"),
 'e_ct_lock': (M, '		substituted = t.lock_colliding_main_substitution_type_text(source, substituted, t.cur_module, t.active_generic_params)', '		substituted = t.subst_type(source, args_ids)'),
 'f_ct_unchanged': (M, '		substituted = t.qualify_generic_alias_cast_type_text(source)\n	}\n	return source_type_name(t.resolve', '		substituted = source\n	}\n	return source_type_name(t.resolve'),
 'g_sum_unlocked': (S, '	if unlocked_id != name_id\n', '	if false && unlocked_id != name_id\n'),
 'h_sum_concrete': (S, 'return if t.lock_colliding_main_generic_type_text(concrete_id, t.cur_module) == concrete_id {', 'return if true || t.lock_colliding_main_generic_type_text(concrete_id, t.cur_module) == concrete_id {'),
 'i_pattern': ('vlib/v/transform/transform.v', 'return if source_type_syntax(candidate_source_id_3).main_fragment() {', 'return if false && source_type_syntax(candidate_source_id_3).main_fragment() {'),
 'j_actual_field': ('vlib/v/types/checker_comptime.v', 'tc.lock_main_homonym_name(method_type_name(unalias_type(tc.parse_type(concrete_name_id))))', 'method_type_name(unalias_type(tc.parse_type(concrete_name_id)))'),
 'k_implements': (K, 'concrete_name_id := tc.lock_main_homonym_name(method_type_name(clean))', 'concrete_name_id := method_type_name(clean)'),
 'l_alias_target': (K, 'targets << tc.lock_main_homonym_name(alias_target_id)', 'targets << alias_target_id'),
}
if len(sys.argv) < 2: print('\n'.join(MUT)); sys.exit()
f, a, b = MUT[sys.argv[1]]; s = open(f).read()
assert s.count(a) == 1, (sys.argv[1], s.count(a)); open(f, 'w').write(s.replace(a, b))
