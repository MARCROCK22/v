module main

fn ret_copied_dyn_f(round int) string {
	text := 'r${round}'
	cb := fn [text] () string {
		return text[0..2]
	}
	return cb()
}

fn case_ret_copied_dyn(round int) {
	got := ret_copied_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
