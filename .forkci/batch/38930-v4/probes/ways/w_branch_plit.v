module main

fn w_branch_plit_f(v string, round int) string {
	cb := fn [v, round] () string {
		return if round >= 0 { v } else { '' }
	}
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_branch_plit(round int) {
	src := 'r0'
	got := w_branch_plit_f(src, round)
	check(got == 'r0', 2)
	check(src == 'r0', 3)
}
