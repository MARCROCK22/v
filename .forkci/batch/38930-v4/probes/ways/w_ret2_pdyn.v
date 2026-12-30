module main

fn w_ret2_pdyn_f(v string, round int) string {
	cb := fn [v] () string {
		return v
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_ret2_pdyn(round int) {
	src := 'r${round}'
	got := w_ret2_pdyn_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
