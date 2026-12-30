module main

fn w_branch_own_f(round int) string {
	v := 'r${round}'.to_owned()
	cb := fn [v, round] () string {
		return if round >= 0 { v } else { '' }
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_branch_own(round int) {
	got := w_branch_own_f(round)
	check(got == 'r${round}', 2)
}
