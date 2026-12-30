module main

fn ret_mutcap_dyn_f(round int) string {
	mut text := 'r${round}'
	cb := fn [mut text] () string {
		if text.len > 90 {
			text = 'x'
		}
		return text
	}
	return cb()
}

fn case_ret_mutcap_dyn(round int) {
	got := ret_mutcap_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
