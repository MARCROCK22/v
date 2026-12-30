module main

fn w_thread_map_f(round int) map[string]string {
	v := {'a': 'r${round}'}
	t := spawn fn [v] () map[string]string {
		return v
	}()
	return t.wait()
}

fn case_w_thread_map(round int) {
	got := w_thread_map_f(round)
	check(got['a'] == 'r${round}', 2)
}
