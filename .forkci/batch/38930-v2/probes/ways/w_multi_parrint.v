module main

fn w_multi_parrint_f(v []int, round int) []int {
	cb := fn [v] () ([]int, []int) {
		return v, v
	}
	a, b := cb()
	check(a == [round, 2], 1)
	return b
}

fn case_w_multi_parrint(round int) {
	src := [round, 2]
	got := w_multi_parrint_f(src, round)
	check(got == [round, 2], 2)
}
