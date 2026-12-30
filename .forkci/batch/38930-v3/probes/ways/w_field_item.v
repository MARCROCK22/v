module main

struct HFieldItem {
mut:
	val Item
}

fn w_field_item_f(round int) HFieldItem {
	v := Item{name: 'r${round}', tags: ['a']}
	cb := fn [v] () HFieldItem {
		return HFieldItem{
			val: v
		}
	}
	first := cb()
	check(first.val.name == 'r${round}' && first.val.tags == ['a'], 1)
	return cb()
}

fn case_w_field_item(round int) {
	got := w_field_item_f(round)
	check(got.val.name == 'r${round}' && got.val.tags == ['a'], 2)
}
