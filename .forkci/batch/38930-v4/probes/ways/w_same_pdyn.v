module main

fn w_same_pdyn_same(x string) string {
	return x
}

fn w_same_pdyn_f(v string, round int) string {
	cb := fn [v] () string {
		return w_same_pdyn_same(v)
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_same_pdyn(round int) {
	src := 'r${round}'
	got := w_same_pdyn_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
