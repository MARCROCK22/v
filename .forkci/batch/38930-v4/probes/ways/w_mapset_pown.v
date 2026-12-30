module main

fn w_mapset_pown_f(v string, round int) map[string]string {
	mut m := map[string]string{}
	cb := fn [v] () string {
		return v
	}
	m['x'] = cb()
	m['y'] = cb()
	return m
}

fn case_w_mapset_pown(round int) {
	src := 'r${round}'.to_owned()
	got := w_mapset_pown_f(src, round)
	check(got['x'] == 'r${round}', 2)
	check(got['y'] == 'r${round}', 2)
	check(src == 'r${round}', 3)
}
