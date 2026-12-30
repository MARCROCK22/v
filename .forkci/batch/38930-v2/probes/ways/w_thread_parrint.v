module main

fn w_thread_parrint_f(v []int, round int) []int {
	t := spawn fn [v] () []int {
		return v
	}()
	return t.wait()
}

fn case_w_thread_parrint(round int) {
	src := [round, 2]
	got := w_thread_parrint_f(src, round)
	check(got == [round, 2], 2)
}
