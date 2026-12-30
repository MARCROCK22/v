module main

fn w_ret2_parrint_f(v []int, round int) []int {
	cb := fn [v] () []int {
		return v
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_ret2_parrint(round int) {
	src := [round, 2]
	got := w_ret2_parrint_f(src, round)
	check(got == [round, 2], 2)
}
