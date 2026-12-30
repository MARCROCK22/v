module main

fn w_mapset_item_f(round int) map[string]Item {
	v := Item{name: 'r${round}', tags: ['a']}
	mut m := map[string]Item{}
	cb := fn [v] () Item {
		return v
	}
	m['x'] = cb()
	m['y'] = cb()
	return m
}

fn case_w_mapset_item(round int) {
	got := w_mapset_item_f(round)
	check(got['x'].name == 'r${round}' && got['x'].tags == ['a'], 2)
	check(got['y'].name == 'r${round}' && got['y'].tags == ['a'], 2)
}
