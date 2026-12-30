module main

struct HAssignPlit {
mut:
	val string
}

fn w_assign_plit_f(v string, round int) HAssignPlit {
	mut h := HAssignPlit{}
	cb := fn [v] (mut h HAssignPlit) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_plit(round int) {
	src := 'r0'
	got := w_assign_plit_f(src, round)
	check(got.val == 'r0', 2)
	check(src == 'r0', 3)
}
