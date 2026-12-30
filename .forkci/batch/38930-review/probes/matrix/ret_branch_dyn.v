module main

fn ret_branch_dyn_f(round int) string {
	text := 'r${round}'
	cb := fn [text] () string {
		return if text.len > 0 { text } else { 'x' }
	}
	return cb()
}

fn case_ret_branch_dyn(round int) {
	got := ret_branch_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
