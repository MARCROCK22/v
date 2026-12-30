module main

struct HAssignDyn {
mut:
	val string
}

fn w_assign_dyn_f(round int) HAssignDyn {
	v := 'r${round}'
	mut h := HAssignDyn{}
	cb := fn [v] (mut h HAssignDyn) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_dyn(round int) {
	got := w_assign_dyn_f(round)
	check(got.val == 'r${round}', 2)
}
