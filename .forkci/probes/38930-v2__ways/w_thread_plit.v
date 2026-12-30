module main

fn w_thread_plit_f(v string, round int) string {
	t := spawn fn [v] () string {
		return v
	}()
	return t.wait()
}

fn case_w_thread_plit(round int) {
	src := 'r0'
	got := w_thread_plit_f(src, round)
	check(got == 'r0', 2)
	check(src == 'r0', 3)
}
