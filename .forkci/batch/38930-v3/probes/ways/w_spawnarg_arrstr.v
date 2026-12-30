module main

fn w_spawnarg_arrstr_same(x []string) []string {
	return x
}

fn w_spawnarg_arrstr_f(round int) []string {
	v := ['r${round}', 'b']
	cb := fn [v] () []string {
		t := spawn w_spawnarg_arrstr_same(v)
		return t.wait()
	}
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_spawnarg_arrstr(round int) {
	got := w_spawnarg_arrstr_f(round)
	check(got == ['r${round}', 'b'], 2)
}
