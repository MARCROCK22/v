module main

fn w_elem_item_f(round int) []Item {
	v := Item{name: 'r${round}', tags: ['a']}
	mut out := []Item{}
	cb := fn [v] () Item {
		return v
	}
	out << cb()
	out << cb()
	return out
}

fn case_w_elem_item(round int) {
	got := w_elem_item_f(round)
	check(got[0].name == 'r${round}' && got[0].tags == ['a'], 2)
	check(got[1].name == 'r${round}' && got[1].tags == ['a'], 2)
}
