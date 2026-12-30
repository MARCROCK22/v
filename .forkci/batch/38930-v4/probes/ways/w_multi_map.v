module main

fn w_multi_map_f(round int) map[string]string {
	v := {'a': 'r${round}'}
	cb := fn [v] () (map[string]string, map[string]string) {
		return v, v
	}
	a, b := cb()
	check(a['a'] == 'r${round}', 1)
	return b
}

fn case_w_multi_map(round int) {
	got := w_multi_map_f(round)
	check(got['a'] == 'r${round}', 2)
}
