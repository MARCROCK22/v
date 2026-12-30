module main

fn w_slice_own_f(round int) string {
	v := 'r${round}'.to_owned()
	cb := fn [v] () string {
		return v[0..2]
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_slice_own(round int) {
	got := w_slice_own_f(round)
	check(got == 'r${round}', 2)
}
