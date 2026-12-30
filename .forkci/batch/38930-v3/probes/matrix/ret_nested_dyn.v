module main

fn ret_nested_dyn_f(round int) string {
	text := 'r${round}'
	cb := fn [text] () string {
		inner := fn [text] () string {
			return text
		}
		return inner()
	}
	return cb()
}

fn case_ret_nested_dyn(round int) {
	got := ret_nested_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
