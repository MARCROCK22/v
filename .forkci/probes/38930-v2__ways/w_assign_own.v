module main

struct HAssignOwn {
mut:
	val string
}

fn w_assign_own_f(round int) HAssignOwn {
	v := 'r${round}'.to_owned()
	mut h := HAssignOwn{}
	cb := fn [v] (mut h HAssignOwn) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_own(round int) {
	got := w_assign_own_f(round)
	check(got.val == 'r${round}', 2)
}
