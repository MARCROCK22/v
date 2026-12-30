module main

fn w_slice_lit_f(round int) string {
	v := 'r0'
	cb := fn [v] () string {
		return v[0..2]
	}
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_slice_lit(round int) {
	got := w_slice_lit_f(round)
	check(got == 'r0', 2)
}
