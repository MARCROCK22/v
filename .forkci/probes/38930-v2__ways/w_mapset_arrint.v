module main

fn w_mapset_arrint_f(round int) map[string][]int {
	v := [round, 2]
	mut m := map[string][]int{}
	cb := fn [v] () []int {
		return v
	}
	m['x'] = cb()
	m['y'] = cb()
	return m
}

fn case_w_mapset_arrint(round int) {
	got := w_mapset_arrint_f(round)
	check(got['x'] == [round, 2], 2)
	check(got['y'] == [round, 2], 2)
}
