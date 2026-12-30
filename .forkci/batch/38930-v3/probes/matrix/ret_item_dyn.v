module main

fn ret_item_dyn_i(round int) Item {
	text := 'r${round}'
	cb := fn [text] () Item {
		return Item{
			name: text
		}
	}
	return cb()
}

fn ret_item_dyn_f(round int) string {
	item := ret_item_dyn_i(round)
	return item.name
}

fn case_ret_item_dyn(round int) {
	got := ret_item_dyn_f(round)
	check(got == 'r${round}', 1)
	check(got.len == 2, 2)
}
