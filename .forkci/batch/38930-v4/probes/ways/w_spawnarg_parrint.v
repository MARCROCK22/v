module main

fn w_spawnarg_parrint_same(x []int) []int {
	return x
}

fn w_spawnarg_parrint_f(v []int, round int) []int {
	cb := fn [v] () []int {
		t := spawn w_spawnarg_parrint_same(v)
		return t.wait()
	}
	first := cb()
	check(first == [round, 2], 1)
	return cb()
}

fn case_w_spawnarg_parrint(round int) {
	src := [round, 2]
	got := w_spawnarg_parrint_f(src, round)
	check(got == [round, 2], 2)
}
