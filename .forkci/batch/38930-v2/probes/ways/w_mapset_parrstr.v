module main

fn w_mapset_parrstr_f(v []string, round int) map[string][]string {
	mut m := map[string][]string{}
	cb := fn [v] () []string {
		return v
	}
	m['x'] = cb()
	m['y'] = cb()
	return m
}

fn case_w_mapset_parrstr(round int) {
	src := ['r${round}', 'b']
	got := w_mapset_parrstr_f(src, round)
	check(got['x'] == ['r${round}', 'b'], 2)
	check(got['y'] == ['r${round}', 'b'], 2)
}
