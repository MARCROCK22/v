module main

fn w_ret2_parrstr_f(v []string, round int) []string {
	cb := fn [v] () []string {
		return v
	}
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_ret2_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_ret2_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
