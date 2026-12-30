module main

fn w_made_arrint_make(round int) fn () []int {
	v := [round, 2]
	return fn [v] () []int {
		return v
	}
}

fn w_made_arrint_f(round int) []int {
	cb := w_made_arrint_make(round)
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_made_arrint(round int) {
	got := w_made_arrint_f(round)
	check(got == [round, 2], 2)
}
