module main

fn w_spawnarg_pown_same(x string) string {
	return x
}

fn w_spawnarg_pown_f(v string, round int) string {
	cb := fn [v] () string {
		t := spawn w_spawnarg_pown_same(v)
		return t.wait()
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_spawnarg_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_spawnarg_pown_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
