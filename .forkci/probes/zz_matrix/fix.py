# fix.py : experiment, possible corrections on top of the patch. Run in the patched checkout.
def r(f, a, b):
    s = open(f).read(); assert s.count(a) == 1, (f, a[:60], s.count(a)); open(f, 'w').write(s.replace(a, b))
# A: the checker does not know a locked name in a match pattern, so the arm narrows nothing.
r('vlib/v/types/checker_tail_stmt.v', "		if is_builtin_type_name_id(candidate_id) || tc.pattern_type_known(candidate_id) || tc.type_symbol_known(candidate_id) {\n			return candidate_id\n		}\n	}\n	return none\n}\n\nfn (tc &TypeChecker) interface_pattern_argument_known",
  "		if is_builtin_type_name_id(candidate_id) || tc.pattern_type_known(candidate_id) || tc.type_symbol_known(candidate_id)\n			|| tc.type_symbol_known(flat.source_type_syntax(candidate_id).main_unlocked()) {\n			return candidate_id\n		}\n	}\n	return none\n}\n\nfn (tc &TypeChecker) interface_pattern_argument_known")
# B: `other.Bound[main.Ban]` has its last dot inside the argument.
r('vlib/v/transform/monomorphize.v', "	value := if source.kind == .selector { unqualified_type(locked) } else { locked }\n",
  "	syntax := source_type_syntax(locked)\n	value := if source.kind == .selector { flat.source_type_composition_two(.concat, unqualified_type(syntax.generic_app_base()), syntax.generic_app_legacy_suffix()) } else { locked }\n")
# C: a container variant of a main sum type is bare, the pattern is locked.
r('vlib/v/transform/transform.v', "	a_has_bracket := a_shape.has(.bracketed)\n	b_has_bracket := b_shape.has(.bracketed)\n	if !a_has_bracket && !b_has_bracket {\n",
  "	a_has_bracket := a_shape.has(.bracketed)\n	b_has_bracket := b_shape.has(.bracketed)\n	if (source_type_syntax(a_id).main_fragment() || source_type_syntax(b_id).main_fragment())\n		&& source_type_syntax(a_id).main_unlocked() == source_type_syntax(b_id).main_unlocked() {\n		return true\n	}\n	if !a_has_bracket && !b_has_bracket {\n")
# D: `T.unaliased_typ` loses the lock twice.
r('vlib/v/transform/monomorphize.v', "		substituted_id := t.resolve_substituted_type_text(t.subst_type(source_type_id(base), args_ids))\n		return source_type_name(t.comptime_typeof_unaliased_type(substituted_id))\n",
  "		base_id := source_type_id(base)\n		locked_id := t.lock_colliding_main_substitution_type_text(base_id, t.subst_type(base_id, args_ids), t.cur_module, t.active_generic_params)\n		unaliased_id := t.comptime_typeof_unaliased_type(t.resolve_substituted_type_text(locked_id))\n		return source_type_name(t.lock_colliding_main_generic_type_text(unaliased_id, t.cur_module))\n")
# E: a locked alias of main (`main.RawHtml`) is stored bare, so it never reached its target.
r('vlib/v/transform/type_propagation.v', "			return t.normalize_type_alias(target_id)\n		}\n		if t.type_authority_has(type_id) { return type_id }\n	}\n",
  "			return t.normalize_type_alias(target_id)\n		}\n		if flat.source_type_query(type_id).has(.main_prefix) {\n			if target_id := t.tc.type_aliases.type_id(source_type_syntax(type_id).main_base()) {\n				return t.normalize_type_alias(t.lock_colliding_main_generic_type_text(target_id, t.cur_module))\n			}\n		}\n		if t.type_authority_has(type_id) { return type_id }\n	}\n")
print('ok')
