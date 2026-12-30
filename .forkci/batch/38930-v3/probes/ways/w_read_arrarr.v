module main

fn w_read_arrarr_read(x [][]string, round int) bool {
	return x == [['r${round}']]
}

fn w_read_arrarr_f(round int) bool {
	v := [['r${round}']]
	cb := fn [v, round] () bool {
		return w_read_arrarr_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_arrarr(round int) {
	got := w_read_arrarr_f(round)
	check(got, 2)
}
