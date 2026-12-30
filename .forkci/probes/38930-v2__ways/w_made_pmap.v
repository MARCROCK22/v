module main

fn w_made_pmap_make(v map[string]string, round int) fn () map[string]string {
	return fn [v] () map[string]string {
		return v
	}
}

fn w_made_pmap_f(v map[string]string, round int) map[string]string {
	cb := w_made_pmap_make(v, round)
	first := cb()
	check(first['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_made_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_made_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
