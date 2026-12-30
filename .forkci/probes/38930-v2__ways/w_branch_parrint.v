module main

fn w_branch_parrint_f(v []int, round int) []int {
	cb := fn [v, round] () []int {
		return if round >= 0 { v } else { []int{} }
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_branch_parrint(round int) {
	src := [round, 2]
	got := w_branch_parrint_f(src, round)
	check(got == [round, 2], 2)
}
