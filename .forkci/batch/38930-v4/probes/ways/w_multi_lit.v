module main

fn w_multi_lit_f(round int) string {
	v := 'r0'
	cb := fn [v] () (string, string) {
		return v, v
	}
	a, b := cb()
	check(a == 'r0', 1)
	return b
}

fn case_w_multi_lit(round int) {
	got := w_multi_lit_f(round)
	check(got == 'r0', 2)
}
