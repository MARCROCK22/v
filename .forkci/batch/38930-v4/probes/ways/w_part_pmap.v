module main

fn w_part_pmap_f(v map[string]string, round int) string {
	cb := fn [v] () string {
		return v['a'] or { '' }
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_part_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_part_pmap_f(src, round)
	check(got == 'r${round}', 2)
}
