module main

fn w_spawnarg_map_same(x map[string]string) map[string]string {
	return x
}

fn w_spawnarg_map_f(round int) map[string]string {
	v := {'a': 'r${round}'}
	cb := fn [v] () map[string]string {
		t := spawn w_spawnarg_map_same(v)
		return t.wait()
	}
	first := cb()
	check(first['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_spawnarg_map(round int) {
	got := w_spawnarg_map_f(round)
	check(got['a'] == 'r${round}', 2)
}
