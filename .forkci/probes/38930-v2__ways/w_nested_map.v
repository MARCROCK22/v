module main

fn w_nested_map_f(round int) map[string]string {
	v := {'a': 'r${round}'}
	cb := fn [v] () map[string]string {
		inner := fn [v] () map[string]string {
			return v
		}
		_ = inner()
		return inner()
	}
	first := cb()
	check(first['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_nested_map(round int) {
	got := w_nested_map_f(round)
	check(got['a'] == 'r${round}', 2)
}
