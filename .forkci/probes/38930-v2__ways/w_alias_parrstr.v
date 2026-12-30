module main

fn w_alias_parrstr_f(v []string, round int) []string {
	cb := fn [v] () []string {
		t := v
		return t
	}
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_alias_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_alias_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
