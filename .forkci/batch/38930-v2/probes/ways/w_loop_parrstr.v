module main

fn w_loop_parrstr_f(v []string, round int) []string {
	mut res := []string{}
	for _ in 0 .. 3 {
		cb := fn [v] () []string {
			return v
		}
		res = cb()
		check(res == ['r${round}', 'b'], 1)
	}
	return res
}

fn case_w_loop_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_loop_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
