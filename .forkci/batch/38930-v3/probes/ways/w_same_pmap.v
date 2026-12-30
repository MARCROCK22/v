module main

fn w_same_pmap_same(x map[string]string) map[string]string {
	return x
}

fn w_same_pmap_f(v map[string]string, round int) map[string]string {
	cb := fn [v] () map[string]string {
		return w_same_pmap_same(v)
	}
	first := cb()
	check(first['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_same_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_same_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
