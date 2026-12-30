module main

fn w_alias_own_f(round int) string {
	v := 'r${round}'.to_owned()
	cb := fn [v] () string {
		t := v
		return t
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_alias_own(round int) {
	got := w_alias_own_f(round)
	check(got == 'r${round}', 2)
}
