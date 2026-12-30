module main

fn w_same_parrint_same(x []int) []int {
	return x
}

fn w_same_parrint_f(v []int, round int) []int {
	cb := fn [v] () []int {
		return w_same_parrint_same(v)
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_same_parrint(round int) {
	src := [round, 2]
	got := w_same_parrint_f(src, round)
	check(got == [round, 2], 2)
}
