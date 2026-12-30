module main

@[manualfree]
fn w_manual_map_f(round int) map[string]string {
	v := {'a': 'r${round}'}
	cb := fn [v] () map[string]string {
		return v
	}
	first := cb()
	check(first['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_manual_map(round int) {
	got := w_manual_map_f(round)
	check(got['a'] == 'r${round}', 2)
}
