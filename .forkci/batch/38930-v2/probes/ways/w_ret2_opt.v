module main

fn w_ret2_opt_f(round int) ?string {
	v := ?string('r${round}')
	cb := fn [v] () ?string {
		return v
	}
	first := cb()
	check((first or { '' }) == 'r${round}', 1)
	return cb()
}

fn case_w_ret2_opt(round int) {
	got := w_ret2_opt_f(round)
	check((got or { '' }) == 'r${round}', 2)
}
