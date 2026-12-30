module main

fn w_after_pdyn_f(v string, round int) string {
	if round >= 0 {
		cb := fn [v] () string {
			return v
		}
		_ = cb()
	}
	check(v == 'r${round}', 1)
	return v
}

fn case_w_after_pdyn(round int) {
	src := 'r${round}'
	got := w_after_pdyn_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
