module main

fn w_branch_pmap_f(v map[string]string, round int) map[string]string {
	cb := fn [v, round] () map[string]string {
		return if round >= 0 { v } else { map[string]string{} }
	}
	first := cb()
	check(first['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_branch_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_branch_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
