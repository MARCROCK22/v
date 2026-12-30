module main

fn ret_nested_lit_f(round int) string {
	text := 'r0'
	cb := fn [text] () string {
		inner := fn [text] () string {
			return text
		}
		return inner()
	}
	return cb()
}

fn case_ret_nested_lit(round int) {
	got := ret_nested_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
