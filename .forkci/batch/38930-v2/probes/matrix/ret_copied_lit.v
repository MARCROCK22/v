module main

fn ret_copied_lit_f(round int) string {
	text := 'r0'
	cb := fn [text] () string {
		return text[0..2]
	}
	return cb()
}

fn case_ret_copied_lit(round int) {
	got := ret_copied_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
