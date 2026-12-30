module main

fn w_branch_lit_f(round int) string {
	v := 'r0'
	cb := fn [v, round] () string {
		return if round >= 0 { v } else { '' }
	}
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_branch_lit(round int) {
	got := w_branch_lit_f(round)
	check(got == 'r0', 2)
}
