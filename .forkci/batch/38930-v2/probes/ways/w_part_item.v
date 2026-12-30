module main

fn w_part_item_f(round int) string {
	v := Item{name: 'r${round}', tags: ['a']}
	cb := fn [v] () string {
		return v.name
	}
	first := cb()
	check(first == 'r${round}', 1)
	return cb()
}

fn case_w_part_item(round int) {
	got := w_part_item_f(round)
	check(got == 'r${round}', 2)
}
