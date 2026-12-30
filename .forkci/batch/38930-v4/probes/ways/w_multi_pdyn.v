module main

fn w_multi_pdyn_f(v string, round int) string {
	cb := fn [v] () (string, string) {
		return v, v
	}
	a, b := cb()
	check(a == 'r${round}', 1)
	return b
}

fn case_w_multi_pdyn(round int) {
	src := 'r${round}'
	got := w_multi_pdyn_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
