# parts11.py q1 | q2 : takes one part of 36118-v11 out of the current checkout.
#   q1: the method of a locked alias   q2: a plain type of main with the name of a generic type
import sys
F = 'vlib/v/transform/'
P = {'q1': (F + 'fn.v', '	if name_id := main_locked_name(alias_name_id) {\n', '	if name_id := main_locked_name(0) {\n'),
     'q2': (F + 'interface.v', 'fn (t &Transformer) is_declared_without_type_params(name_id u32) bool {\n	if isnil(t.tc) { return false }\n', 'fn (t &Transformer) is_declared_without_type_params(name_id u32) bool {\n	if isnil(t.tc) || name_id != 0 { return false }\n')}
f, a, b = P[sys.argv[1]]
s = open(f, newline='').read()
if s.count(a) != 1: sys.exit(f'{sys.argv[1]}: found {s.count(a)} times in {f}')
open(f, 'w', newline='').write(s.replace(a, b)); print(sys.argv[1], f)
