module main

fn w_mapset_plit_f(v string, round int) map[string]string {
	mut m := map[string]string{}
	cb := fn [v] () string {
		return v
	}
	m['x'] = cb()
	m['y'] = cb()
	return m
}

fn case_w_mapset_plit(round int) {
	src := 'r0'
	got := w_mapset_plit_f(src, round)
	check(got['x'] == 'r0', 2)
	check(got['y'] == 'r0', 2)
	check(src == 'r0', 3)
}
