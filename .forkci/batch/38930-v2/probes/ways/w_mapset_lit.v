module main

fn w_mapset_lit_f(round int) map[string]string {
	v := 'r0'
	mut m := map[string]string{}
	cb := fn [v] () string {
		return v
	}
	m['x'] = cb()
	m['y'] = cb()
	return m
}

fn case_w_mapset_lit(round int) {
	got := w_mapset_lit_f(round)
	check(got['x'] == 'r0', 2)
	check(got['y'] == 'r0', 2)
}
