module main

struct HAssignItem {
mut:
	val Item
}

fn w_assign_item_f(round int) HAssignItem {
	v := Item{name: 'r${round}', tags: ['a']}
	mut h := HAssignItem{}
	cb := fn [v] (mut h HAssignItem) {
		h.val = v
	}
	cb(mut h)
	cb(mut h)
	return h
}

fn case_w_assign_item(round int) {
	got := w_assign_item_f(round)
	check(got.val.name == 'r${round}' && got.val.tags == ['a'], 2)
}
