module main

fn w_spawnarg_plit_same(x string) string {
	return x
}

fn w_spawnarg_plit_f(v string, round int) string {
	cb := fn [v] () string {
		t := spawn w_spawnarg_plit_same(v)
		return t.wait()
	}
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_spawnarg_plit(round int) {
	src := 'r0'
	got := w_spawnarg_plit_f(src, round)
	check(got == 'r0', 2)
	check(src == 'r0', 3)
}
