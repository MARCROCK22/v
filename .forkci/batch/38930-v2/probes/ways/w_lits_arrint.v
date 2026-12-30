module main

fn w_lits_arrint_f(round int) [][]int {
	v := [round, 2]
	cb := fn [v] () [][]int {
		return [v]
	}
	first := cb()
	check(first[0] == [round, 2], 1)
	return cb()
}

fn case_w_lits_arrint(round int) {
	got := w_lits_arrint_f(round)
	check(got[0] == [round, 2], 2)
}
