# parts7.py ncm | nar | v6 | v4 : takes parts of 36118-v7 away in the current checkout.
#   ncm: the comparison of function arguments without the lock   nar: the lock of the arguments, back to the lock of the result
#   v6: both   v4: both, and the two parts that were new in v6 (names of variants, implicit `str`)
import sys
TR, TS, MO = 'vlib/v/transform/transform.v', 'vlib/v/types/checker_tail_stmt.v', 'vlib/v/transform/monomorphize.v'
ncm = [(TR, '	if (a.fn_fragment() || b.fn_fragment())\n		&& source_type_syntax(a.main_unlocked()).compact_fn_spelling() == source_type_syntax(b.main_unlocked()).compact_fn_spelling() {\n',
            '	if (a.fn_fragment() || b.fn_fragment()) && a.compact_fn_spelling() == b.compact_fn_spelling() {\n')]
nar = [(MO, '				locked_args := args_ids.map(t.lock_colliding_main_generic_type_text(it, t.cur_module))\n				substituted = t.subst_type(source, locked_args)\n',
            '				substituted = t.lock_colliding_main_substitution_type_text(source, substituted, t.cur_module, t.active_generic_params)\n')]
fix = [(TR, '	return source_type_syntax(syntax.main_unlocked()).unqualified()\n', '	return syntax.unqualified()\n'),
       (TS, '		if unlocked_id != clean_id {\n', '		if unlocked_id != clean_id && clean_id == 0 {\n')]
for f, a, b in {'ncm': ncm, 'nar': nar, 'v6': ncm + nar, 'v4': ncm + nar + fix}[sys.argv[1]]:
    s = open(f, newline='').read()
    if s.count(a) != 1: sys.exit(f'{sys.argv[1]}: found {s.count(a)} times in {f}')
    open(f, 'w', newline='').write(s.replace(a, b)); print(sys.argv[1], f)
