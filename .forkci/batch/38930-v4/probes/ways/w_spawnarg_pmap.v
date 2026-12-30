module main

fn w_spawnarg_pmap_same(x map[string]string) map[string]string {
	return x
}

fn w_spawnarg_pmap_f(v map[string]string, round int) map[string]string {
	cb := fn [v] () map[string]string {
		t := spawn w_spawnarg_pmap_same(v)
		return t.wait()
	}
	first := cb()
	check(first['a'] == 'r${round}', 1)
	return cb()
}

fn case_w_spawnarg_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_spawnarg_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
