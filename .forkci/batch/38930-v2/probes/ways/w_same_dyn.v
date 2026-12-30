module main

fn w_same_dyn_same(x string) string {
	return x
}

fn w_same_dyn_f(round int) string {
	v := 'r${round}'
	cb := fn [v] () string {
		return w_same_dyn_same(v)
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_same_dyn(round int) {
	got := w_same_dyn_f(round)
	check(got == 'r${round}', 2)
}
