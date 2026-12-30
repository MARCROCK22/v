module main

fn w_made_item_make(round int) fn () Item {
	v := Item{name: 'r${round}', tags: ['a']}
	return fn [v] () Item {
		return v
	}
}

fn w_made_item_f(round int) Item {
	cb := w_made_item_make(round)
	first := cb()
	check(first.name == 'r${round}' && first.tags == ['a'], 1)
	return cb()
}

fn case_w_made_item(round int) {
	got := w_made_item_f(round)
	check(got.name == 'r${round}' && got.tags == ['a'], 2)
}
