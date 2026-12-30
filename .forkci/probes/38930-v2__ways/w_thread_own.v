module main

fn w_thread_own_f(round int) string {
	v := 'r${round}'.to_owned()
	t := spawn fn [v] () string {
		return v
	}()
	return t.wait()
}

fn case_w_thread_own(round int) {
	got := w_thread_own_f(round)
	check(got == 'r${round}', 2)
}
