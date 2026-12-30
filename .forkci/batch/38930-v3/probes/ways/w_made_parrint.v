module main

fn w_made_parrint_make(v []int, round int) fn () []int {
	return fn [v] () []int {
		return v
	}
}

fn w_made_parrint_f(v []int, round int) []int {
	cb := w_made_parrint_make(v, round)
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_made_parrint(round int) {
	src := [round, 2]
	got := w_made_parrint_f(src, round)
	check(got == [round, 2], 2)
}
