module main

struct HAssignPown {
mut:
	val string
}

fn w_assign_pown_f(v string, round int) HAssignPown {
	mut h := HAssignPown{}
	cb := fn [v] (mut h HAssignPown) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_assign_pown_f(src, round)
	check(got.val == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
