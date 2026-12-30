module main

fn w_slice_arrint_f(round int) []int {
	v := [round, 2]
	cb := fn [v] () []int {
		return v[0..2]
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_slice_arrint(round int) {
	got := w_slice_arrint_f(round)
	check(got == [round, 2], 2)
}
