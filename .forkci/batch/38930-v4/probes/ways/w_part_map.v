module main

fn w_part_map_f(round int) string {
	v := {'a': 'r${round}'}
	cb := fn [v] () string {
		return v['a'] or { '' }
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_part_map(round int) {
	got := w_part_map_f(round)
	check(got == 'r${round}', 2)
}
