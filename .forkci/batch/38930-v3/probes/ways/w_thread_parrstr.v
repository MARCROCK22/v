module main

fn w_thread_parrstr_f(v []string, round int) []string {
	t := spawn fn [v] () []string {
		return v
	}()
	return t.wait()
}

fn case_w_thread_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_thread_parrstr_f(src, round)
	check(got == ['r${round}', 'b'], 2)
}
