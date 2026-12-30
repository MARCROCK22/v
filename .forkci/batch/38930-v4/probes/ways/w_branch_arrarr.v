module main

fn w_branch_arrarr_f(round int) [][]string {
	v := [['r${round}']]
	cb := fn [v, round] () [][]string {
		return if round >= 0 { v } else { [][]string{} }
	}
	first := cb()
	check(first == [['r${round}']], 1)
	return cb()
}

fn case_w_branch_arrarr(round int) {
	got := w_branch_arrarr_f(round)
	check(got == [['r${round}']], 2)
}
