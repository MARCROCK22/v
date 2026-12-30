module main

fn w_thread_pdyn_f(v string, round int) string {
	t := spawn fn [v] () string {
		return v
	}()
	return t.wait()
}

fn case_w_thread_pdyn(round int) {
	src := 'r${round}'
	got := w_thread_pdyn_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
