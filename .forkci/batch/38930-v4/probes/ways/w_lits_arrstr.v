module main

fn w_lits_arrstr_f(round int) [][]string {
	v := ['r${round}', 'b']
	cb := fn [v] () [][]string {
		return [v]
	}
	first := cb()
	check(first[0] == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_lits_arrstr(round int) {
	got := w_lits_arrstr_f(round)
	check(got[0] == ['r${round}', 'b'], 2)
}
