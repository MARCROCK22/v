module main

fn ret_outer_dyn_f(round int) string {
	mut res := ''
	if round >= 0 {
		text := 'r${round}'
		cb := fn [text] () string {
			return text
		}
		res = cb()
	}
	return res
}

fn case_ret_outer_dyn(round int) {
	got := ret_outer_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
