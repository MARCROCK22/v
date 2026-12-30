module main

fn w_lits_item_f(round int) []Item {
	v := Item{name: 'r${round}', tags: ['a']}
	cb := fn [v] () []Item {
		return [v]
	}
	first := cb()
	check(first[0].name == 'r${round}' && first[0].tags == ['a'], 1)
	return cb()
}

fn case_w_lits_item(round int) {
	got := w_lits_item_f(round)
	check(got[0].name == 'r${round}' && got[0].tags == ['a'], 2)
}
