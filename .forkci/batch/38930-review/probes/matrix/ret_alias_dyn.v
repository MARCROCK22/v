module main

fn ret_alias_dyn_f(round int) string {
	text := 'r${round}'
	cb := fn [text] () string {
		t := text
		return t
	}
	r := cb()
	return r
}

fn case_ret_alias_dyn(round int) {
	got := ret_alias_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
