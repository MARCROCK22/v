module main

fn w_mapset_map_f(round int) map[string]map[string]string {
	v := {'a': 'r${round}'}
	mut m := map[string]map[string]string{}
	cb := fn [v] () map[string]string {
		return v
	}
	m['x'] = cb()
	m['y'] = cb()
	return m
}

fn case_w_mapset_map(round int) {
	got := w_mapset_map_f(round)
	check(got['x']['a'] == 'r${round}', 2)
	check(got['y']['a'] == 'r${round}', 2)
}
