module main

fn w_thread_opt_f(round int) ?string {
	v := ?string('r${round}')
	t := spawn fn [v] () ?string {
		return v
	}()
	return t.wait()
}

fn case_w_thread_opt(round int) {
	got := w_thread_opt_f(round)
	check((got or { '' }) == 'r${round}', 2)
}
