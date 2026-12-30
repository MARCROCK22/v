module main

fn w_multi_arrarr_f(round int) [][]string {
	v := [['r${round}']]
	cb := fn [v] () ([][]string, [][]string) {
		return v, v
	}
	a, b := cb()
	check(a == [['r${round}']], 1)
	return b
}

fn case_w_multi_arrarr(round int) {
	got := w_multi_arrarr_f(round)
	check(got == [['r${round}']], 2)
}
