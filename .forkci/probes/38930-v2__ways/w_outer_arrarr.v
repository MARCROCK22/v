module main

fn w_outer_arrarr_f(round int) [][]string {
	mut res := [][]string{}
	if round >= 0 {
		v := [['r${round}']]
		cb := fn [v] () [][]string {
			return v
		}
		res = cb()
		res = cb()
	}
	return res
}

fn case_w_outer_arrarr(round int) {
	got := w_outer_arrarr_f(round)
	check(got == [['r${round}']], 2)
}
