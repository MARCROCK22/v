module main

fn ret_sum_lit_s(round int) Value {
	text := Value('r0')
	cb := fn [text] () Value {
		return text
	}
	return cb()
}

fn ret_sum_lit_f(round int) string {
	v := ret_sum_lit_s(round)
	if v is string {
		return v
	}
	return ''
}

fn case_ret_sum_lit(round int) {
	got := ret_sum_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
