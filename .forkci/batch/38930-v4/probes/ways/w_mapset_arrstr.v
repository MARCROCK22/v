module main

fn w_mapset_arrstr_f(round int) map[string][]string {
	v := ['r${round}', 'b']
	mut m := map[string][]string{}
	cb := fn [v] () []string {
		return v
	}
	m['x'] = cb()
	m['y'] = cb()
	return m
}

fn case_w_mapset_arrstr(round int) {
	got := w_mapset_arrstr_f(round)
	check(got['x'] == ['r${round}', 'b'], 2)
	check(got['y'] == ['r${round}', 'b'], 2)
}
