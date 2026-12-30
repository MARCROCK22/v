module main

fn w_lits_parrint_f(v []int, round int) [][]int {
	cb := fn [v] () [][]int {
		return [v]
	}
	first := cb()
	check(first[0] == [round, 2], 1)
	return cb()
}

fn case_w_lits_parrint(round int) {
	src := [round, 2]
	got := w_lits_parrint_f(src, round)
	check(got[0] == [round, 2], 2)
}
