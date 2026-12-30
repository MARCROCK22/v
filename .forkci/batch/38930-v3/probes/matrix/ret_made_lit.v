module main

fn ret_made_lit_make(round int) fn () string {
	text := 'r0'
	return fn [text] () string {
		return text
	}
}

fn ret_made_lit_f(round int) string {
	cb := ret_made_lit_make(round)
	return cb()
}

fn case_ret_made_lit(round int) {
	got := ret_made_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
