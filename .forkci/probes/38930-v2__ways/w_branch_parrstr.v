module main

fn w_branch_parrstr_f(v []string, round int) []string {
	cb := fn [v, round] () []string {
		return if round >= 0 { v } else { []string{} }
	}
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_branch_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_branch_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
