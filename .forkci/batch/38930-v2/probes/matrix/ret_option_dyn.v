module main

fn ret_option_dyn_o(round int) ?string {
	text := ?string('r${round}')
	cb := fn [text] () ?string {
		return text
	}
	return cb()
}

fn ret_option_dyn_f(round int) string {
	return ret_option_dyn_o(round) or { 'none' }
}

fn case_ret_option_dyn(round int) {
	got := ret_option_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
