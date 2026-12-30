module main

fn w_multi_item_f(round int) Item {
	v := Item{name: 'r${round}', tags: ['a']}
	cb := fn [v] () (Item, Item) {
		return v, v
	}
	a, b := cb()
	check(a.name == 'r${round}' && a.tags == ['a'], 1)
	return b
}

fn case_w_multi_item(round int) {
	got := w_multi_item_f(round)
	check(got.name == 'r${round}' && got.tags == ['a'], 2)
}
