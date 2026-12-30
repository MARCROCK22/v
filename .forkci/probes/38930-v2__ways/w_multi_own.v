module main

fn w_multi_own_f(round int) string {
	v := 'r${round}'.to_owned()
	cb := fn [v] () (string, string) {
		return v, v
	}
	a, b := cb()
	check(a == 'r${round}', 1)
	return b
}

fn case_w_multi_own(round int) {
	got := w_multi_own_f(round)
	check(got == 'r${round}', 2)
}
