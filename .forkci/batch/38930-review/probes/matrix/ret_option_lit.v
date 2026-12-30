module main

fn ret_option_lit_o(round int) ?string {
	text := ?string('r0')
	cb := fn [text] () ?string {
		return text
	}
	return cb()
}

fn ret_option_lit_f(round int) string {
	return ret_option_lit_o(round) or { 'none' }
}

fn case_ret_option_lit(round int) {
	got := ret_option_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
