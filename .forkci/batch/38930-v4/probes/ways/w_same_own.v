module main

fn w_same_own_same(x string) string {
	return x
}

fn w_same_own_f(round int) string {
	v := 'r${round}'.to_owned()
	cb := fn [v] () string {
		return w_same_own_same(v)
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_same_own(round int) {
	got := w_same_own_f(round)
	check(got == 'r${round}', 2)
}
