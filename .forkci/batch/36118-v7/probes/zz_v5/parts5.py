# parts5.py lock | nodispatch : in the current checkout of 36118-v5, puts back the part that v5 dropped (this gives v4), or takes one more part away.
import sys
M = {
 'lock': ('vlib/v/transform/transform.v', '			return t.tc.parse_resolution_type_in_file(candidate_source_id_3, t.cur_file).source_type_id()\n',
   '			resolved := t.tc.parse_resolution_type_in_file(candidate_source_id_3, t.cur_file).source_type_id()\n			return if source_type_syntax(candidate_source_id_3).main_fragment() {\n				t.lock_colliding_main_generic_type_text(resolved, t.cur_module)\n			} else {\n				resolved\n			}\n'),
 'nodispatch': ('vlib/v/gen/c/interface.v', '	if unlocked_id != pattern_key_id {\n', '	if unlocked_id != pattern_key_id && iface_id == 0 {\n'),
}
f, a, b = M[sys.argv[1]]; s = open(f, newline='').read()
if s.count(a) != 1: sys.exit(f'{sys.argv[1]}: found {s.count(a)} times')
open(f, 'w', newline='').write(s.replace(a, b)); print(f)
