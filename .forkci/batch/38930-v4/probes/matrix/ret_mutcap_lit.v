module main

fn ret_mutcap_lit_f(round int) string {
	mut text := 'r0'
	cb := fn [mut text] () string {
		if text.len > 90 {
			text = 'x'
		}
		return text
	}
	return cb()
}

fn case_ret_mutcap_lit(round int) {
	got := ret_mutcap_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
