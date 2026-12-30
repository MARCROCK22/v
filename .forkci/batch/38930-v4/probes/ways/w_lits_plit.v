module main

fn w_lits_plit_f(v string, round int) []string {
	cb := fn [v] () []string {
		return [v]
	}
	first := cb()
	check(first[0] == 'r0', 1)
	return cb()
}

fn case_w_lits_plit(round int) {
	src := 'r0'
	got := w_lits_plit_f(src, round)
	check(got[0] == 'r0', 2)
	check(src == 'r0', 3)
}
