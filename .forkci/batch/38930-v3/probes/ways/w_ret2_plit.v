module main

fn w_ret2_plit_f(v string, round int) string {
	cb := fn [v] () string {
		return v
	}
	first := cb()
	check(first == 'r0', 1)
	return cb()
}

fn case_w_ret2_plit(round int) {
	src := 'r0'
	got := w_ret2_plit_f(src, round)
	check(got == 'r0', 2)
	check(src == 'r0', 3)
}
