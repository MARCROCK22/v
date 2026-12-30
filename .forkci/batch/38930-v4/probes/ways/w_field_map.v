module main

struct HFieldMap {
mut:
	val map[string]string
}

fn w_field_map_f(round int) HFieldMap {
	v := {'a': 'r${round}'}
	cb := fn [v] () HFieldMap {
		return HFieldMap{
			val: v
		}
	}
	first := cb()
	check(first.val['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_field_map(round int) {
	got := w_field_map_f(round)
	check(got.val['a'] == 'r${round}', 2)
}
