# parts10.py p1 | p2 : keeps only one part of 36118-v10 in the current checkout.
#   p1: without the names of the tables as they are   p2: without the lock of the late id
import sys
F = 'vlib/v/transform/'
P = {'p1': (F + 'interface.v', '	name_id := t.lock_colliding_main_generic_type_text(impl_id, t.cur_module)\n	if name_id == impl_id ||', '	name_id := impl_id\n	if name_id == impl_id ||'),
     'p2': (F + 'sum.v', '	for name in [locked_name_id, source_type_syntax(locked_name_id).compact_fn_spelling()] {\n', '	for name in [concrete_id, source_type_syntax(concrete_id).compact_fn_spelling()] {\n')}
f, a, b = P[sys.argv[1]]
s = open(f, newline='').read()
if s.count(a) != 1: sys.exit(f'{sys.argv[1]}: found {s.count(a)} times in {f}')
open(f, 'w', newline='').write(s.replace(a, b)); print(sys.argv[1], f)
