module main

fn w_spawnarg_parrstr_same(x []string) []string {
	return x
}

fn w_spawnarg_parrstr_f(v []string, round int) []string {
	cb := fn [v] () []string {
		t := spawn w_spawnarg_parrstr_same(v)
		return t.wait()
	}
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_spawnarg_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_spawnarg_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
