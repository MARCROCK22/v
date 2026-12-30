module main

fn w_keep_item_keep(mut l []Item, x Item) {
	l << x
}

fn w_keep_item_f(round int) []Item {
	v := Item{name: 'r${round}', tags: ['a']}
	mut out := []Item{}
	cb := fn [v] (mut l []Item) {
		w_keep_item_keep(mut l, v)
	}
	cb(mut out)
	cb(mut out)
	return out
}

fn case_w_keep_item(round int) {
	got := w_keep_item_f(round)
	check(got[0].name == 'r${round}' && got[0].tags == ['a'], 2)
	check(got[1].name == 'r${round}' && got[1].tags == ['a'], 2)
}
