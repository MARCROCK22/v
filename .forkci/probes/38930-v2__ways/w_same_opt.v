module main

fn w_same_opt_same(x ?string) ?string {
	return x
}

fn w_same_opt_f(round int) ?string {
	v := ?string('r${round}')
	cb := fn [v] () ?string {
		return w_same_opt_same(v)
	}
	first := cb()
	check((first or { '' }) == 'r${round}', 1)
	return cb()
}

fn case_w_same_opt(round int) {
	got := w_same_opt_f(round)
	check((got or { '' }) == 'r${round}', 2)
}
