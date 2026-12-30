module main

fn ret_generic_lit_g[T](text T) T {
	cb := fn [text] [T] () T {
		return text
	}
	return cb()
}

fn ret_generic_lit_f(round int) string {
	return ret_generic_lit_g('r0')
}

fn case_ret_generic_lit(round int) {
	got := ret_generic_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
