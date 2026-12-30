module main

fn w_made_opt_make(round int) fn () ?string {
	v := ?string('r${round}')
	return fn [v] () ?string {
		return v
	}
}

fn w_made_opt_f(round int) ?string {
	cb := w_made_opt_make(round)
	first := cb()
	check((first or { '' }) == 'r${round}', 1)
	return cb()
}

fn case_w_made_opt(round int) {
	got := w_made_opt_f(round)
	check((got or { '' }) == 'r${round}', 2)
}
