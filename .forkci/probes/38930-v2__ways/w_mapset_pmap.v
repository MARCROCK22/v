module main

fn w_mapset_pmap_f(v map[string]string, round int) map[string]map[string]string {
	mut m := map[string]map[string]string{}
	cb := fn [v] () map[string]string {
		return v
	}
	m['x'] = cb()
	m['y'] = cb()
	return m
}

fn case_w_mapset_pmap(round int) {
	src := {'a': 'r${round}'}
	got := w_mapset_pmap_f(src, round)
	check(got['x']['a'] == 'r${round}', 2)
	check(got['y']['a'] == 'r${round}', 2)
}
