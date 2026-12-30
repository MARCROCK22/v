module main

struct HAssignArrarr {
mut:
	val [][]string
}

fn w_assign_arrarr_f(round int) HAssignArrarr {
	v := [['r${round}']]
	mut h := HAssignArrarr{}
	cb := fn [v] (mut h HAssignArrarr) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_arrarr(round int) {
	got := w_assign_arrarr_f(round)
	check(got.val == [['r${round}']], 2)
}
