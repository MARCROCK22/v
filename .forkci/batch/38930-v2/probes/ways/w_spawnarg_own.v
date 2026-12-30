module main

fn w_spawnarg_own_same(x string) string {
	return x
}

fn w_spawnarg_own_f(round int) string {
	v := 'r${round}'.to_owned()
	cb := fn [v] () string {
		t := spawn w_spawnarg_own_same(v)
		return t.wait()
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_spawnarg_own(round int) {
	got := w_spawnarg_own_f(round)
	check(got == 'r${round}', 2)
}
