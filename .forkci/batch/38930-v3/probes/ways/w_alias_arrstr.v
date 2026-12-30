module main

fn w_alias_arrstr_f(round int) []string {
	v := ['r${round}', 'b']
	cb := fn [v] () []string {
		t := v
		return t
	}
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_alias_arrstr(round int) {
	got := w_alias_arrstr_f(round)
	check(got == ['r${round}', 'b'], 2)
}
