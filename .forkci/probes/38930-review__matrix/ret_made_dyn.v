module main

fn ret_made_dyn_make(round int) fn () string {
	text := 'r${round}'
	return fn [text] () string {
		return text
	}
}

fn ret_made_dyn_f(round int) string {
	cb := ret_made_dyn_make(round)
	return cb()
}

fn case_ret_made_dyn(round int) {
	got := ret_made_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
