module main

fn ret_branch_lit_f(round int) string {
	text := 'r0'
	cb := fn [text] () string {
		return if text.len > 0 { text } else { 'x' }
	}
	return cb()
}

fn case_ret_branch_lit(round int) {
	got := ret_branch_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
