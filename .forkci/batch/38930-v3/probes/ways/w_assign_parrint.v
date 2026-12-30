module main

struct HAssignParrint {
mut:
	val []int
}

fn w_assign_parrint_f(v []int, round int) HAssignParrint {
	mut h := HAssignParrint{}
	cb := fn [v] (mut h HAssignParrint) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_parrint(round int) {
	src := [round, 2]
	got := w_assign_parrint_f(src, round)
	check(got.val == [round, 2], 2)
}
