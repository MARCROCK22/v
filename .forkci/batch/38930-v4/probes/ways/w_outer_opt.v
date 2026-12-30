module main

fn w_outer_opt_f(round int) ?string {
	mut res := ?string(none)
	if round >= 0 {
		v := ?string('r${round}')
		cb := fn [v] () ?string {
			return v
		}
		res = cb()
		res = cb()
	}
	return res
}

fn case_w_outer_opt(round int) {
	got := w_outer_opt_f(round)
	check((got or { '' }) == 'r${round}', 2)
}
