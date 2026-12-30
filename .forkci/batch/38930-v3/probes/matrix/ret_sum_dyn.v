module main

fn ret_sum_dyn_s(round int) Value {
	text := Value('r${round}')
	cb := fn [text] () Value {
		return text
	}
	return cb()
}

fn ret_sum_dyn_f(round int) string {
	v := ret_sum_dyn_s(round)
	if v is string {
		return v
	}
	return ''
}

fn case_ret_sum_dyn(round int) {
	got := ret_sum_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
