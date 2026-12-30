module main

fn w_multi_pmap_f(v map[string]string, round int) map[string]string {
	cb := fn [v] () (map[string]string, map[string]string) {
		return v, v
	}
	a, b := cb()
	check(a['a'] == 'r${round}', 1)
	return b
}

fn case_w_multi_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_multi_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
