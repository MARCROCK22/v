module main

fn w_mapset_parrint_f(v []int, round int) map[string][]int {
	mut m := map[string][]int{}
	cb := fn [v] () []int {
		return v
	}
	m['x'] = cb()
	m['y'] = cb()
	return m
}

fn case_w_mapset_parrint(round int) {
	src := [round, 2]
	got := w_mapset_parrint_f(src, round)
	check(got['x'] == [round, 2], 2)
	check(got['y'] == [round, 2], 2)
}
