module main

fn w_read_own_read(x string, round int) bool {
	return x == 'r${round}'
}

fn w_read_own_f(round int) bool {
	v := 'r${round}'.to_owned()
	cb := fn [v, round] () bool {
		return w_read_own_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_own(round int) {
	got := w_read_own_f(round)
	check(got, 2)
}
