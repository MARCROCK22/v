module main

fn ret_item_lit_i(round int) Item {
	text := 'r0'
	cb := fn [text] () Item {
		return Item{
			name: text
		}
	}
	return cb()
}

fn ret_item_lit_f(round int) string {
	item := ret_item_lit_i(round)
	return item.name
}

fn case_ret_item_lit(round int) {
	got := ret_item_lit_f(round)
	check(got == 'r0', 1)
	check(got.len == 2, 2)
}
