module main

fn w_thread_arrint_f(round int) []int {
	v := [round, 2]
	t := spawn fn [v] () []int {
		return v
	}()
	return t.wait()
}

fn case_w_thread_arrint(round int) {
	got := w_thread_arrint_f(round)
	check(got == [round, 2], 2)
}
