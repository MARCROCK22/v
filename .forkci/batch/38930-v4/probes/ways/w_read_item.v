module main

fn w_read_item_read(x Item, round int) bool {
	return x.name == 'r${round}' && x.tags == ['a']
}

fn w_read_item_f(round int) bool {
	v := Item{name: 'r${round}', tags: ['a']}
	cb := fn [v, round] () bool {
		return w_read_item_read(v, round)
	}
	return cb() && cb() && cb()
}

fn case_w_read_item(round int) {
	got := w_read_item_f(round)
	check(got, 2)
}
