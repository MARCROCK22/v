module main

fn ret_param_dyn_g(text string) string {
	cb := fn [text] () string {
		return text
	}
	return cb()
}

fn ret_param_dyn_f(round int) string {
	return ret_param_dyn_g('r${round}')
}

fn case_ret_param_dyn(round int) {
	got := ret_param_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
