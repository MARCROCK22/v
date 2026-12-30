module main

@[manualfree]
fn w_manual_pmap_f(v map[string]string, round int) map[string]string {
	cb := fn [v] () map[string]string {
		return v
	}
	first := cb()
	check(first['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_manual_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_manual_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
