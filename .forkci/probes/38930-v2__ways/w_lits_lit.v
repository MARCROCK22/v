module main

fn w_lits_lit_f(round int) []string {
	v := 'r0'
	cb := fn [v] () []string {
		return [v]
	}
	first := cb()
	check(first[0] == 'r0', 1)
	return cb()
}

fn case_w_lits_lit(round int) {
	got := w_lits_lit_f(round)
	check(got[0] == 'r0', 2)
}
