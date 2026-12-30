module main

fn w_read_opt_read(x ?string, round int) bool {
	return (x or { '' }) == 'r${round}'
}

fn w_read_opt_f(round int) bool {
	v := ?string('r${round}')
	cb := fn [v, round] () bool {
		return w_read_opt_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_opt(round int) {
	got := w_read_opt_f(round)
	check(got, 2)
}
