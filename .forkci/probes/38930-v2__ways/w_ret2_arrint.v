module main

fn w_ret2_arrint_f(round int) []int {
	v := [round, 2]
	cb := fn [v] () []int {
		return v
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_ret2_arrint(round int) {
	got := w_ret2_arrint_f(round)
	check(got == [round, 2], 2)
}
