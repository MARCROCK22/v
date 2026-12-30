module main

fn w_multi_plit_f(v string, round int) string {
	cb := fn [v] () (string, string) {
		return v, v
	}
	a, b := cb()
	check(a == 'r0', 1)
	return b
}

fn case_w_multi_plit(round int) {
	src := 'r0'
	got := w_multi_plit_f(src, round)
	check(got == 'r0', 2)
	check(src == 'r0', 3)
}
