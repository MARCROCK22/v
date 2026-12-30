module main

fn w_branch_opt_f(round int) ?string {
	v := ?string('r${round}')
	cb := fn [v, round] () ?string {
		return if round >= 0 { v } else { ?string(none) }
	}
	first := cb()
	check((first or { '' }) == 'r${round}', 1)
	return cb()
}

fn case_w_branch_opt(round int) {
	got := w_branch_opt_f(round)
	check((got or { '' }) == 'r${round}', 2)
}
