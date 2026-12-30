module main

fn w_after_dyn_f(round int) string {
	v := 'r${round}'
	if round >= 0 {
		cb := fn [v] () string {
			return v
		}
		_ = cb()
	}
	check(v == 'r${round}', 1)
	return v
}

fn case_w_after_dyn(round int) {
	got := w_after_dyn_f(round)
	check(got == 'r${round}', 2)
}
