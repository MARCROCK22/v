module main

fn w_mapset_arrarr_f(round int) map[string][][]string {
	v := [['r${round}']]
	mut m := map[string][][]string{}
	cb := fn [v] () [][]string {
		return v
	}
	m['x'] = cb()
	m['y'] = cb()
	return m
}

fn case_w_mapset_arrarr(round int) {
	got := w_mapset_arrarr_f(round)
	check(got['x'] == [['r${round}']], 2)
	check(got['y'] == [['r${round}']], 2)
}
