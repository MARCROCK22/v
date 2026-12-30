module main

fn w_part_parrstr_f(v []string, round int) string {
	cb := fn [v] () string {
		return v[0]
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_part_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_part_parrstr_f(src, round)
	check(got == 'r${round}', 2)
}
