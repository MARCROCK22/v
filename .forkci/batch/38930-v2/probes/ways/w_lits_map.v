module main

fn w_lits_map_f(round int) []map[string]string {
	v := {'a': 'r${round}'}
	cb := fn [v] () []map[string]string {
		return [v]
	}
	first := cb()
	check(first[0]['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_lits_map(round int) {
	got := w_lits_map_f(round)
	check(got[0]['a'] == 'r${round}', 2)
}
