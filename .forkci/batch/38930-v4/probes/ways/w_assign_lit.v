module main

struct HAssignLit {
mut:
	val string
}

fn w_assign_lit_f(round int) HAssignLit {
	v := 'r0'
	mut h := HAssignLit{}
	cb := fn [v] (mut h HAssignLit) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_lit(round int) {
	got := w_assign_lit_f(round)
	check(got.val == 'r0', 2)
}
