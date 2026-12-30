module main

fn w_made_arrstr_make(round int) fn () []string {
	v := ['r${round}', 'b']
	return fn [v] () []string {
		return v
	}
}

fn w_made_arrstr_f(round int) []string {
	cb := w_made_arrstr_make(round)
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_made_arrstr(round int) {
	got := w_made_arrstr_f(round)
	check(got == ['r${round}', 'b'], 2)
}
