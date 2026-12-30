module main

fn w_branch_arrint_f(round int) []int {
	v := [round, 2]
	cb := fn [v, round] () []int {
		return if round >= 0 { v } else { []int{} }
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_branch_arrint(round int) {
	got := w_branch_arrint_f(round)
	check(got == [round, 2], 2)
}
