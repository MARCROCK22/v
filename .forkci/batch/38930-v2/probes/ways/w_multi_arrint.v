module main

fn w_multi_arrint_f(round int) []int {
	v := [round, 2]
	cb := fn [v] () ([]int, []int) {
		return v, v
	}
	a, b := cb()
	check(a == [round, 2], 1)
	return b
}

fn case_w_multi_arrint(round int) {
	got := w_multi_arrint_f(round)
	check(got == [round, 2], 2)
}
