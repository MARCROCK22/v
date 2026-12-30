module main

fn w_read_arrstr_read(x []string, round int) bool {
	return x == ['r${round}', 'b']
}

fn w_read_arrstr_f(round int) bool {
	v := ['r${round}', 'b']
	cb := fn [v, round] () bool {
		return w_read_arrstr_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_arrstr(round int) {
	got := w_read_arrstr_f(round)
	check(got, 2)
}
