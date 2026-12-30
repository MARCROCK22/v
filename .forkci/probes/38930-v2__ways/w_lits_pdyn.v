module main

fn w_lits_pdyn_f(v string, round int) []string {
	cb := fn [v] () []string {
		return [v]
	}
	first := cb()
	check(first[0] == 'r${round}', 1)
	return cb()
}

fn case_w_lits_pdyn(round int) {
	src := 'r${round}'
	got := w_lits_pdyn_f(src, round)
	check(got[0] == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
