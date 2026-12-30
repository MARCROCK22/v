module main

fn w_nested_opt_f(round int) ?string {
	v := ?string('r${round}')
	cb := fn [v] () ?string {
		inner := fn [v] () ?string {
			return v
		}
		_ = inner()
		return inner()
	}
	first := cb()
	check((first or { '' }) == 'r${round}', 1)
	return cb()
}

fn case_w_nested_opt(round int) {
	got := w_nested_opt_f(round)
	check((got or { '' }) == 'r${round}', 2)
}
