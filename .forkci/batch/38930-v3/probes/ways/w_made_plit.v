module main

fn w_made_plit_make(v string, round int) fn () string {
	return fn [v] () string {
		return v
	}
}

fn w_made_plit_f(v string, round int) string {
	cb := w_made_plit_make(v, round)
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_made_plit(round int) {
	src := 'r0'
	got := w_made_plit_f(src, round)
	check(got == 'r0', 2)
	check(src == 'r0', 3)
}
