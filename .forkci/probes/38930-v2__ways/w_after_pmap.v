module main

fn w_after_pmap_f(v map[string]string, round int) map[string]string {
	if round >= 0 {
		cb := fn [v] () map[string]string {
			return v
		}
		_ = cb()
	}
	check(v['a'] == 'r${round}', 1)
	return v
}

fn case_w_after_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_after_pmap_f(src, round)
	check(got['a'] == 'r${round}', 2)
}
