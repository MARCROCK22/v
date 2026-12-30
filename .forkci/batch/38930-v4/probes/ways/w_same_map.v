module main

fn w_same_map_same(x map[string]string) map[string]string {
	return x
}

fn w_same_map_f(round int) map[string]string {
	v := {'a': 'r${round}'}
	cb := fn [v] () map[string]string {
		return w_same_map_same(v)
	}
	first := cb()
	check(first['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_same_map(round int) {
	got := w_same_map_f(round)
	check(got['a'] == 'r${round}', 2)
}
