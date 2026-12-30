module main

fn w_slice_parrint_f(v []int, round int) []int {
	cb := fn [v] () []int {
		return v[0..2]
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_slice_parrint(round int) {
	src := [round, 2]
	got := w_slice_parrint_f(src, round)
	check(got == [round, 2], 2)
}
