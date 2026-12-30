module main

fn w_made_arrarr_make(round int) fn () [][]string {
	v := [['r${round}']]
	return fn [v] () [][]string {
		return v
	}
}

fn w_made_arrarr_f(round int) [][]string {
	cb := w_made_arrarr_make(round)
	first := cb()
	check(first == [['r${round}']], 1)
	return cb()
}

fn case_w_made_arrarr(round int) {
	got := w_made_arrarr_f(round)
	check(got == [['r${round}']], 2)
}
