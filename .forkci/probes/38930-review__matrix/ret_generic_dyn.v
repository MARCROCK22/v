module main

fn ret_generic_dyn_g[T](text T) T {
	cb := fn [text] [T] () T {
		return text
	}
	return cb()
}

fn ret_generic_dyn_f(round int) string {
	return ret_generic_dyn_g('r${round}')
}

fn case_ret_generic_dyn(round int) {
	got := ret_generic_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
