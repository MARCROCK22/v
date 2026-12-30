module main

fn w_thread_pmap_f(v map[string]string, round int) map[string]string {
	t := spawn fn [v] () map[string]string {
		return v
	}()
	return t.wait()
}

fn case_w_thread_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_thread_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
