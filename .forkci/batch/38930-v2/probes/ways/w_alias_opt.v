module main

fn w_alias_opt_f(round int) ?string {
	v := ?string('r${round}')
	cb := fn [v] () ?string {
		t := v
		return t
	}
	first := cb()
	check((first or { '' }) == 'r${round}', 1)
	return cb()
}

fn case_w_alias_opt(round int) {
	got := w_alias_opt_f(round)
	check((got or { '' }) == 'r${round}', 2)
}
