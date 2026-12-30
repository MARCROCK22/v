module main

fn w_nested_item_f(round int) Item {
	v := Item{name: 'r${round}', tags: ['a']}
	cb := fn [v] () Item {
		inner := fn [v] () Item {
			return v
		}
		_ = inner()
		return inner()
	}
	first := cb()
	check(first.name == 'r${round}' && first.tags == ['a'], 1)
	return cb()
}

fn case_w_nested_item(round int) {
	got := w_nested_item_f(round)
	check(got.name == 'r${round}' && got.tags == ['a'], 2)
}
