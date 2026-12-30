module main

fn w_same_lit_same(x string) string {
	return x
}

fn w_same_lit_f(round int) string {
	v := 'r0'
	cb := fn [v] () string {
		return w_same_lit_same(v)
	}
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_same_lit(round int) {
	got := w_same_lit_f(round)
	check(got == 'r0', 2)
}
