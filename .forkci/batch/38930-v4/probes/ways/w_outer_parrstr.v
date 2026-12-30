module main

fn w_outer_parrstr_f(v []string, round int) []string {
	mut res := []string{}
	if round >= 0 {
		cb := fn [v] () []string {
			return v
		}
		res = cb()
		res = cb()
	}
	return res
}

fn case_w_outer_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_outer_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
