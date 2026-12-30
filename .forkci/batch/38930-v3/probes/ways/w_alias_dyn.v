module main

fn w_alias_dyn_f(round int) string {
	v := 'r${round}'
	cb := fn [v] () string {
		t := v
		return t
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_alias_dyn(round int) {
	got := w_alias_dyn_f(round)
	check(got == 'r${round}', 2)
}
