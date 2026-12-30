module main

fn w_made_lit_make(round int) fn () string {
	v := 'r0'
	return fn [v] () string {
		return v
	}
}

fn w_made_lit_f(round int) string {
	cb := w_made_lit_make(round)
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_made_lit(round int) {
	got := w_made_lit_f(round)
	check(got == 'r0', 2)
}
