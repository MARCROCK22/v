module main

fn w_branch_map_f(round int) map[string]string {
	v := {'a': 'r${round}'}
	cb := fn [v, round] () map[string]string {
		return if round >= 0 { v } else { map[string]string{} }
	}
	first := cb()
	check(first['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_branch_map(round int) {
	got := w_branch_map_f(round)
	check(got['a'] == 'r${round}', 2)
}
