module main

fn w_thread_arrarr_f(round int) [][]string {
	v := [['r${round}']]
	t := spawn fn [v] () [][]string {
		return v
	}()
	return t.wait()
}

fn case_w_thread_arrarr(round int) {
	got := w_thread_arrarr_f(round)
	check(got == [['r${round}']], 2)
}
