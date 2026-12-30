module main

fn w_spawnarg_lit_same(x string) string {
	return x
}

fn w_spawnarg_lit_f(round int) string {
	v := 'r0'
	cb := fn [v] () string {
		t := spawn w_spawnarg_lit_same(v)
		return t.wait()
	}
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_spawnarg_lit(round int) {
	got := w_spawnarg_lit_f(round)
	check(got == 'r0', 2)
}
