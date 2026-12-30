# mut_v3.py            : names of the parts of the patch that can be switched off
# mut_v3.py <name>     : switches one off in the current checkout
# mut_v3.py --check    : each part must be found exactly once
import sys
TR, TY = 'vlib/v/transform/', 'vlib/v/types/checker_tail_stmt.v'
M = {
 'alias_behind_lock': (TR + 'type_propagation.v', '		if target_id := t.locked_main_alias_target(type_id) {', '		if target_id := t.locked_main_alias_target(0) {'),
 'generic_alias_behind_lock': (TR + 'type_propagation.v', '	if main_locked { candidates << source_type_syntax(base).main_base() }\n', ''),
 'sum_variant_unlocked': (TR + 'transform.v', '	if !pattern.main_fragment() || source_type_syntax(variant_id).main_fragment() { return false }\n', '	if pattern_id != 0 { return false }\n'),
 'struct_condition_of_alias': (TR + 'transform.v', '\n					|| t.generic_exact_alias_name_known(source_type_syntax(candidate_id).main_base())))', '))'),
 'equivalent_names_locked': (TR + 'sum.v', 'mut seen, t.lock_colliding_main_generic_type_text(alias_source_id, t.cur_module))\n			t.push_interface_alias_equivalent_name(mut names, mut seen, t.lock_colliding_main_generic_type_text(target, t.cur_module))', 'mut seen, alias_source_id)\n			t.push_interface_alias_equivalent_name(mut names, mut seen, target)'),
 'impl_name_unlocked': (TR + 'sum.v', '	if unlocked_id != name_id\n', '	if name_id == 0 && unlocked_id != name_id\n'),
 'selector_pattern': (TR + 'monomorphize.v', 'flat.source_type_composition_two(.concat, unqualified_type(syntax.generic_app_base()),\n			syntax.generic_app_legacy_suffix())', 'if syntax.generic_app_valid() { unqualified_type(locked) } else { locked }'),
 'condition_name_owner': (TR + 'monomorphize.v', '	if substituted == source { return t.qualify_generic_alias_cast_type_text(source) }\n	return t.lock_colliding_main_substitution_type_text(source, substituted, t.cur_module, t.active_generic_params)\n', '	return substituted\n'),
 'unaliased_locked': (TR + 'monomorphize.v', '	return t.lock_colliding_main_generic_type_text(t.comptime_typeof_unaliased_type(type_id), t.cur_module)\n', '	return t.comptime_typeof_unaliased_type(type_id)\n'),
 'variant_condition_locked': (TR + 'comptime.v', '	return source_type_name(t.lock_colliding_main_generic_type_text(item.typ, t.cur_module))\n', '	return item.typ_text()\n'),
 'checker_instance_pattern': (TY, '			|| tc.is_qualified_generic_instance(node.source_value_id())\n', ''),
 'checker_sum_exact': (TY, '			if concrete == variant_syntax.main_unlocked() { return concrete }\n', '			if concrete == 0 { return concrete }\n'),
 'checker_alias_method': (TY, '	if receiver !is Alias { return false }\n', '	if receiver !is Alias || indexed.len > 0 { return false }\n'),
}
if len(sys.argv) < 2:
    print('\n'.join(M)); sys.exit()
for n in (M if sys.argv[1] == '--check' else [sys.argv[1]]):
    f, a, b = M[n]; s = open(f).read()
    if s.count(a) != 1: sys.exit(f'{n}: found {s.count(a)} times')
    if sys.argv[1] != '--check': open(f, 'w').write(s.replace(a, b))
