module main

fn w_read_pmap_read(x map[string]string, round int) bool {
	return x['a'] == 'r${round}'
}

fn w_read_pmap_f(v map[string]string, round int) bool {
	cb := fn [v, round] () bool {
		return w_read_pmap_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_read_pmap_f(src, round)
	check(got, 2)
}
