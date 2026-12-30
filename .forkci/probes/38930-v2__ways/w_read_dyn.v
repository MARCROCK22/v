module main

fn w_read_dyn_read(x string, round int) bool {
	return x == 'r${round}'
}

fn w_read_dyn_f(round int) bool {
	v := 'r${round}'
	cb := fn [v, round] () bool {
		return w_read_dyn_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_dyn(round int) {
	got := w_read_dyn_f(round)
	check(got, 2)
}
