module main

fn w_read_map_read(x map[string]string, round int) bool {
	return x['a'] == 'r${round}'
}

fn w_read_map_f(round int) bool {
	v := {'a': 'r${round}'}
	cb := fn [v, round] () bool {
		return w_read_map_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_map(round int) {
	got := w_read_map_f(round)
	check(got, 2)
}
