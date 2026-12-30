module main

fn w_read_pdyn_read(x string, round int) bool {
	return x == 'r${round}'
}

fn w_read_pdyn_f(v string, round int) bool {
	cb := fn [v, round] () bool {
		return w_read_pdyn_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_pdyn(round int) {
	src := 'r${round}'
	got := w_read_pdyn_f(src, round)
	check(got, 2)
	check(src == 'r${round}', 3)
}
