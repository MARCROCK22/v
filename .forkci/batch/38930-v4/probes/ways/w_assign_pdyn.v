module main

struct HAssignPdyn {
mut:
	val string
}

fn w_assign_pdyn_f(v string, round int) HAssignPdyn {
	mut h := HAssignPdyn{}
	cb := fn [v] (mut h HAssignPdyn) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_pdyn(round int) {
	src := 'r${round}'
	got := w_assign_pdyn_f(src, round)
	check(got.val == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
