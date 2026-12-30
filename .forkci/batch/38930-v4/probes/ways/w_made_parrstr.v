module main

fn w_made_parrstr_make(v []string, round int) fn () []string {
	return fn [v] () []string {
		return v
	}
}

fn w_made_parrstr_f(v []string, round int) []string {
	cb := w_made_parrstr_make(v, round)
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_made_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_made_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
