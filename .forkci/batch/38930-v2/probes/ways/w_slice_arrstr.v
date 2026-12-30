module main

fn w_slice_arrstr_f(round int) []string {
	v := ['r${round}', 'b']
	cb := fn [v] () []string {
		return v[0..2]
	}
	first := cb()
	check(first == ['r${round}', 'b'], 1)
	return cb()
}

fn case_w_slice_arrstr(round int) {
	got := w_slice_arrstr_f(round)
	check(got == ['r${round}', 'b'], 2)
}
