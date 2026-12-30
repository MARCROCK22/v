module main

fn w_alias_item_f(round int) Item {
	v := Item{name: 'r${round}', tags: ['a']}
	cb := fn [v] () Item {
		t := v
		return t
	}
	first := cb()
	check(first.name == 'r${round}' && first.tags == ['a'], 1)
	return cb()
}

fn case_w_alias_item(round int) {
	got := w_alias_item_f(round)
	check(got.name == 'r${round}' && got.tags == ['a'], 2)
}
