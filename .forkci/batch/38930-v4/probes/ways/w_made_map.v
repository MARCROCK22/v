module main

fn w_made_map_make(round int) fn () map[string]string {
	v := {'a': 'r${round}'}
	return fn [v] () map[string]string {
		return v
	}
}

fn w_made_map_f(round int) map[string]string {
	cb := w_made_map_make(round)
	first := cb()
	check(first['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_made_map(round int) {
	got := w_made_map_f(round)
	check(got['a'] == 'r${round}', 2)
}
