module main

fn w_branch_arrstr_f(round int) []string {
	v := ['r${round}', 'b']
	cb := fn [v, round] () []string {
		return if round >= 0 { v } else { []string{} }
	}
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_branch_arrstr(round int) {
	got := w_branch_arrstr_f(round)
	check(got == ['r${round}', 'b'], 2)
}
