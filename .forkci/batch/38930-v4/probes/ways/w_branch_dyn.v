module main

fn w_branch_dyn_f(round int) string {
	v := 'r${round}'
	cb := fn [v, round] () string {
		return if round >= 0 { v } else { '' }
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_branch_dyn(round int) {
	got := w_branch_dyn_f(round)
	check(got == 'r${round}', 2)
}
