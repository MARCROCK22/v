module main

fn w_thread_arrstr_f(round int) []string {
	v := ['r${round}', 'b']
	t := spawn fn [v] () []string {
		return v
	}()
	return t.wait()
}

fn case_w_thread_arrstr(round int) {
	got := w_thread_arrstr_f(round)
	check(got == ['r${round}', 'b'], 2)
}
