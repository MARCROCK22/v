module main

fn w_spawnarg_item_same(x Item) Item {
	return x
}

fn w_spawnarg_item_f(round int) Item {
	v := Item{name: 'r${round}', tags: ['a']}
	cb := fn [v] () Item {
		t := spawn w_spawnarg_item_same(v)
		return t.wait()
	}
	first := cb()
	check(first.name == 'r${round}' && first.tags == ['a'], 1)
	return cb()
}

fn case_w_spawnarg_item(round int) {
	got := w_spawnarg_item_f(round)
	check(got.name == 'r${round}' && got.tags == ['a'], 2)
}
