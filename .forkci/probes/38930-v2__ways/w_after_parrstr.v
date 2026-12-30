module main

fn w_after_parrstr_f(v []string, round int) []string {
	if round >= 0 {
		cb := fn [v] () []string {
			return v
		}
		_ = cb()
	}
	check(v == ['r${round}', 'b'], 1)
	return v
}

fn case_w_after_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_after_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
