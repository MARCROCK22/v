module main

fn w_alias_arrint_f(round int) []int {
	v := [round, 2]
	cb := fn [v] () []int {
		t := v
		return t
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_alias_arrint(round int) {
	got := w_alias_arrint_f(round)
	check(got == [round, 2], 2)
}
