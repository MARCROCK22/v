module main

fn w_loop_opt_f(round int) ?string {
	v := ?string('r${round}')
	mut res := ?string(none)
	for _ in 0 .. 3 {
		cb := fn [v] () ?string {
			return v
		}
		res = cb()
		check((res or { '' }) == 'r${round}', 1)
	}
	return res
}

fn case_w_loop_opt(round int) {
	got := w_loop_opt_f(round)
	check((got or { '' }) == 'r${round}', 2)
}
