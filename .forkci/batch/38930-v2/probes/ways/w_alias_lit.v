module main

fn w_alias_lit_f(round int) string {
	v := 'r0'
	cb := fn [v] () string {
		t := v
		return t
	}
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_alias_lit(round int) {
	got := w_alias_lit_f(round)
	check(got == 'r0', 2)
}
