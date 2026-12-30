module main

fn w_slice_pdyn_f(v string, round int) string {
	cb := fn [v] () string {
		return v[0..2]
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_slice_pdyn(round int) {
	src := 'r${round}'
	got := w_slice_pdyn_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
