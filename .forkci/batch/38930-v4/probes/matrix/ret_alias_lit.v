module main

fn ret_alias_lit_f(round int) string {
	text := 'r0'
	cb := fn [text] () string {
		t := text
		return t
	}
	r := cb()
	return r
}

fn case_ret_alias_lit(round int) {
	got := ret_alias_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
