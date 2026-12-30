# parts8.py ncm | alk | v6 : changes one part of 36118-v8 in the current checkout.
#   ncm, v6: the comparison of function arguments as in v6   alk: the lock of the arguments, as in v7
import sys
TR, MO = 'vlib/v/transform/transform.v', 'vlib/v/transform/monomorphize.v'
ncm = [(TR, '	if (a.fn_fragment() || b.fn_fragment())\n		&& source_type_syntax(a.main_unlocked()).compact_fn_spelling() == source_type_syntax(b.main_unlocked()).compact_fn_spelling() {\n',
            '	if (a.fn_fragment() || b.fn_fragment()) && a.compact_fn_spelling() == b.compact_fn_spelling() {\n')]
alk = [(MO, '			if substituted != source && !has_shape(source, .map_type)\n				&& source_type_syntax(source).generic_app_valid() {\n				// The lock also leaves out the parameter names of a function, as a variant does.\n				substituted = t.lock_colliding_main_substitution_type_text(source, substituted, t.cur_module, t.active_generic_params)\n',
            '			if substituted != source && !has_shape(source, .map_type)\n				&& source_type_syntax(source).generic_app_valid() {\n				locked_args := args_ids.map(t.lock_colliding_main_generic_type_text(it, t.cur_module))\n				substituted = t.subst_type(source, locked_args)\n')]
for f, a, b in {'ncm': ncm, 'v6': ncm, 'alk': alk}[sys.argv[1]]:
    s = open(f, newline='').read()
    if s.count(a) != 1: sys.exit(f'{sys.argv[1]}: found {s.count(a)} times in {f}')
    open(f, 'w', newline='').write(s.replace(a, b)); print(sys.argv[1], f)
