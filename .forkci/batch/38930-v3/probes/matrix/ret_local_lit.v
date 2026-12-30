module main

fn ret_local_lit_f(round int) string {
	text := 'r0'
	cb := fn [text] () string {
		return text
	}
	return cb()
}

fn case_ret_local_lit(round int) {
	got := ret_local_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
