module main

fn w_branch_pdyn_f(v string, round int) string {
	cb := fn [v, round] () string {
		return if round >= 0 { v } else { '' }
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_branch_pdyn(round int) {
	src := 'r${round}'
	got := w_branch_pdyn_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
