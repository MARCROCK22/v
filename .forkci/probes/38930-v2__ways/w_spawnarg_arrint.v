module main

fn w_spawnarg_arrint_same(x []int) []int {
	return x
}

fn w_spawnarg_arrint_f(round int) []int {
	v := [round, 2]
	cb := fn [v] () []int {
		t := spawn w_spawnarg_arrint_same(v)
		return t.wait()
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_spawnarg_arrint(round int) {
	got := w_spawnarg_arrint_f(round)
	check(got == [round, 2], 2)
}
