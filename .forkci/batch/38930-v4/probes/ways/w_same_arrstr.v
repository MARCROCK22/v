module main

fn w_same_arrstr_same(x []string) []string {
	return x
}

fn w_same_arrstr_f(round int) []string {
	v := ['r${round}', 'b']
	cb := fn [v] () []string {
		return w_same_arrstr_same(v)
	}
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_same_arrstr(round int) {
	got := w_same_arrstr_f(round)
	check(got == ['r${round}', 'b'], 2)
}
