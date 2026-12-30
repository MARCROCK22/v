module main

fn w_lits_parrstr_f(v []string, round int) [][]string {
	cb := fn [v] () [][]string {
		return [v]
	}
	first := cb()
	check(first[0] == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_lits_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_lits_parrstr_f(src, round)
	check(got[0] == ['r${round}', 'b'], 2)
}
