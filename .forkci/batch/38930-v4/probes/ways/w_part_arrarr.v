module main

fn w_part_arrarr_f(round int) []string {
	v := [['r${round}']]
	cb := fn [v] () []string {
		return v[0]
	}
	first := cb()
	check(first == ['r${round}'], 1)
	return cb()
}

fn case_w_part_arrarr(round int) {
	got := w_part_arrarr_f(round)
	check(got == ['r${round}'], 2)
}
