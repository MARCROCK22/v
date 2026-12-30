module main

fn w_outer_item_f(round int) Item {
	mut res := Item{}
	if round >= 0 {
		v := Item{name: 'r${round}', tags: ['a']}
		cb := fn [v] () Item {
			return v
		}
		res = cb()
		res = cb()
	}
	return res
}

fn case_w_outer_item(round int) {
	got := w_outer_item_f(round)
	check(got.name == 'r${round}' && got.tags == ['a'], 2)
}
