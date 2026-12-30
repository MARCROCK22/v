module main

fn w_lits_arrarr_f(round int) [][][]string {
	v := [['r${round}']]
	cb := fn [v] () [][][]string {
		return [v]
	}
	first := cb()
	check(first[0] == [['r${round}']], 1)
	return cb()
}

fn case_w_lits_arrarr(round int) {
	got := w_lits_arrarr_f(round)
	check(got[0] == [['r${round}']], 2)
}
