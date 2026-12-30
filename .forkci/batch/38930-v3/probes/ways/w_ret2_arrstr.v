module main

fn w_ret2_arrstr_f(round int) []string {
	v := ['r${round}', 'b']
	cb := fn [v] () []string {
		return v
	}
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_ret2_arrstr(round int) {
	got := w_ret2_arrstr_f(round)
	check(got == ['r${round}', 'b'], 2)
}
