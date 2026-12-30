module main

fn w_multi_parrstr_f(v []string, round int) []string {
	cb := fn [v] () ([]string, []string) {
		return v, v
	}
	a, b := cb()
	check(a == ['r${round}', 'b'], 1)
	return b
}

fn case_w_multi_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_multi_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
