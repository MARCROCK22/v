module main

struct HAssignArrint {
mut:
	val []int
}

fn w_assign_arrint_f(round int) HAssignArrint {
	v := [round, 2]
	mut h := HAssignArrint{}
	cb := fn [v] (mut h HAssignArrint) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_arrint(round int) {
	got := w_assign_arrint_f(round)
	check(got.val == [round, 2], 2)
}
