module main

fn w_thread_pown_f(v string, round int) string {
	t := spawn fn [v] () string {
		return v
	}()
	return t.wait()
}

fn case_w_thread_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_thread_pown_f(src, round)
	check(got == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
