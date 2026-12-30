module main

fn w_after_opt_f(round int) ?string {
	v := ?string('r${round}')
	if round >= 0 {
		cb := fn [v] () ?string {
			return v
		}
		_ = cb()
	}
	check((v or { '' }) == 'r${round}', 1)
	return v
}

fn case_w_after_opt(round int) {
	got := w_after_opt_f(round)
	check((got or { '' }) == 'r${round}', 2)
}
