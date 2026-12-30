module main

fn w_branch_item_f(round int) Item {
	v := Item{name: 'r${round}', tags: ['a']}
	cb := fn [v, round] () Item {
		return if round >= 0 { v } else { Item{} }
	}
	first := cb()
	check(first.name == 'r${round}' && first.tags == ['a'], 1)
	return cb()
}

fn case_w_branch_item(round int) {
	got := w_branch_item_f(round)
	check(got.name == 'r${round}' && got.tags == ['a'], 2)
}
