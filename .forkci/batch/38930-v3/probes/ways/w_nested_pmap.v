module main

fn w_nested_pmap_f(v map[string]string, round int) map[string]string {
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

fn case_w_nested_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_nested_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
