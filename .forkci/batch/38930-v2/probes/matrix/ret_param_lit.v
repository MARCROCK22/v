module main

fn ret_param_lit_g(text string) string {
	cb := fn [text] () string {
		return text
	}
	return cb()
}

fn ret_param_lit_f(round int) string {
	return ret_param_lit_g('r0')
}

fn case_ret_param_lit(round int) {
	got := ret_param_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
