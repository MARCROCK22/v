module main

fn w_same_parrstr_same(x []string) []string {
	return x
}

fn w_same_parrstr_f(v []string, round int) []string {
	cb := fn [v] () []string {
		return w_same_parrstr_same(v)
	}
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_same_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_same_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
