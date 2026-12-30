module main

fn ret_outer_lit_f(round int) string {
	mut res := ''
	if round >= 0 {
		text := 'r0'
		cb := fn [text] () string {
			return text
		}
		res = cb()
	}
	return res
}

fn case_ret_outer_lit(round int) {
	got := ret_outer_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
