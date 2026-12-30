module main

fn w_lits_pmap_f(v map[string]string, round int) []map[string]string {
	cb := fn [v] () []map[string]string {
		return [v]
	}
	first := cb()
	check(first[0]['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_lits_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_lits_pmap_f(src, round)
	check(got[0]['a'] == 'r${round}', 2)
}
