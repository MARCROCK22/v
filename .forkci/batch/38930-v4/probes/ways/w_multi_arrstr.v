module main

fn w_multi_arrstr_f(round int) []string {
	v := ['r${round}', 'b']
	cb := fn [v] () ([]string, []string) {
		return v, v
	}
	a, b := cb()
	check(a == ['r${round}', 'b'], 1)
	return b
}

fn case_w_multi_arrstr(round int) {
	got := w_multi_arrstr_f(round)
	check(got == ['r${round}', 'b'], 2)
}
