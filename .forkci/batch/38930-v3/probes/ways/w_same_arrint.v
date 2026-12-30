module main

fn w_same_arrint_same(x []int) []int {
	return x
}

fn w_same_arrint_f(round int) []int {
	v := [round, 2]
	cb := fn [v] () []int {
		return w_same_arrint_same(v)
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_same_arrint(round int) {
	got := w_same_arrint_f(round)
	check(got == [round, 2], 2)
}
