module main

fn w_alias_map_f(round int) map[string]string {
	v := {'a': 'r${round}'}
	cb := fn [v] () map[string]string {
		t := v
		return t
	}
	first := cb()
	check(first['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_alias_map(round int) {
	got := w_alias_map_f(round)
	check(got['a'] == 'r${round}', 2)
}
