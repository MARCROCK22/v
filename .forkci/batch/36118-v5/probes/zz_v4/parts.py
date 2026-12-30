# parts.py            : names of the parts of the patch that can be switched off
# parts.py --check    : each part must be found exactly once
# parts.py <name>     : switches one off in the current checkout and prints the file; the old content is in <file>.keep
import sys
TR, TY, GC = 'vlib/v/transform/', 'vlib/v/types/', 'vlib/v/gen/c/'
M = {
 'is_not_pinned': (TR + 'monomorphize.v', '			if substituted != source && !has_shape(source, .map_type)\n', '			if node.kind != .is_expr && substituted != source && !has_shape(source, .map_type)\n'),
 'as_not_pinned': (TR + 'monomorphize.v', '			if substituted != source && !has_shape(source, .map_type)\n', '			if node.kind != .as_expr && substituted != source && !has_shape(source, .map_type)\n'),
 'maps_pinned_too': (TR + 'monomorphize.v', '			if substituted != source && !has_shape(source, .map_type)\n', '			if substituted != source && source != 0\n'),
 'pattern_lock_dropped': (TR + 'transform.v', '			return if source_type_syntax(candidate_source_id_3).main_fragment() {\n', '			return if source_type_syntax(candidate_source_id_3).main_fragment() && iface == 0 {\n'),
 'dispatch_id_of_locked_name': (GC + 'interface.v', '	if unlocked_id != pattern_key_id {\n', '	if unlocked_id != pattern_key_id && iface_id == 0 {\n'),
 'field_type_parsed_again': (GC + 'stmt.v', '	typ := g.tc.struct_field_type(owner_id, field_name) or { return none }\n	if typ !is types.Unknown && typ !is types.Void {\n		return typ\n',
   '	raw_source_id := g.tc.struct_field_type_name(owner_id, field_name) or { return none }\n	typ := g.tc.parse_type(raw_source_id)\n	if typ !is types.Unknown && typ !is types.Void {\n		return *typ\n'),
 'implements_by_bare_name': (TY + 'checker_tail_stmt.v', 'concrete_name_id := tc.lock_main_homonym_name(method_type_name(clean))', 'concrete_name_id := method_type_name(clean)'),
 'alias_target_by_bare_name': (TY + 'checker_tail_stmt.v', 'targets << tc.lock_main_homonym_name(alias_target_id)', 'targets << alias_target_id'),
 'interface_field_by_bare_name': (TY + 'checker_comptime.v', 'tc.lock_main_homonym_name(method_type_name(unalias_type(tc.parse_type(concrete_name_id))))', 'method_type_name(unalias_type(tc.parse_type(concrete_name_id)))'),
 'generic_homonym': (TY + 'checker_tail_stmt.v', '	decl_id := if syntax.generic_app_valid() { syntax.generic_app_base() } else { name_id }\n	homonym_id', '	decl_id := if syntax.generic_app_valid() && name_id == 0 { syntax.generic_app_base() } else { name_id }\n	homonym_id'),
}
if len(sys.argv) < 2:
    print('\n'.join(M)); sys.exit()
for n in (M if sys.argv[1] == '--check' else [sys.argv[1]]):
    f, a, b = M[n]; s = open(f, newline='').read()
    if s.count(a) != 1: sys.exit(f'{n}: found {s.count(a)} times')
    if sys.argv[1] != '--check':
        open(f + '.keep', 'w', newline='').write(s); open(f, 'w', newline='').write(s.replace(a, b)); print(f)
