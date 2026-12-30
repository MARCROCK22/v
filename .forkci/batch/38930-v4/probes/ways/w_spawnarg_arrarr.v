module main

fn w_spawnarg_arrarr_same(x [][]string) [][]string {
	return x
}

fn w_spawnarg_arrarr_f(round int) [][]string {
	v := [['r${round}']]
	cb := fn [v] () [][]string {
		t := spawn w_spawnarg_arrarr_same(v)
		return t.wait()
	}
	first := cb()
	check(first == [['r${round}']], 1)
	return cb()
}

fn case_w_spawnarg_arrarr(round int) {
	got := w_spawnarg_arrarr_f(round)
	check(got == [['r${round}']], 2)
}
