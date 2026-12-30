module main

fn w_alias_arrarr_f(round int) [][]string {
	v := [['r${round}']]
	cb := fn [v] () [][]string {
		t := v
		return t
	}
	first := cb()
	check(first == [['r${round}']], 1)
	return cb()
}

fn case_w_alias_arrarr(round int) {
	got := w_alias_arrarr_f(round)
	check(got == [['r${round}']], 2)
}
