module main

fn w_read_parrstr_read(x []string, round int) bool {
	return x == ['r${round}', 'b']
}

fn w_read_parrstr_f(v []string, round int) bool {
	cb := fn [v, round] () bool {
		return w_read_parrstr_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_read_parrstr_f(src, round)
	check(got, 2)
}
