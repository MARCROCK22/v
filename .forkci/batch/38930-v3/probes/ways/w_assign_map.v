module main

struct HAssignMap {
mut:
	val map[string]string
}

fn w_assign_map_f(round int) HAssignMap {
	v := {'a': 'r${round}'}
	mut h := HAssignMap{}
	cb := fn [v] (mut h HAssignMap) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_map(round int) {
	got := w_assign_map_f(round)
	check(got.val['a'] == 'r${round}', 2)
}
