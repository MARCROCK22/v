module main

fn w_thread_lit_f(round int) string {
	v := 'r0'
	t := spawn fn [v] () string {
		return v
	}()
	return t.wait()
}

fn case_w_thread_lit(round int) {
	got := w_thread_lit_f(round)
	check(got == 'r0', 2)
}
