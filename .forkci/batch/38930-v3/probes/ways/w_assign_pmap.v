module main

struct HAssignPmap {
mut:
	val map[string]string
}

fn w_assign_pmap_f(v map[string]string, round int) HAssignPmap {
	mut h := HAssignPmap{}
	cb := fn [v] (mut h HAssignPmap) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_assign_pmap_f(src, round)
	check(got.val['a'] == 'r${round}', 2)
}
