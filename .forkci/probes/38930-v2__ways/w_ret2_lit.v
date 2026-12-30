module main

fn w_ret2_lit_f(round int) string {
	v := 'r0'
	cb := fn [v] () string {
		return v
	}
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_ret2_lit(round int) {
	got := w_ret2_lit_f(round)
	check(got == 'r0', 2)
}
