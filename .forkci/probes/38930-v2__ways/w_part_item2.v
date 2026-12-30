module main

fn w_part_item2_f(round int) []string {
	v := Item{name: 'r${round}', tags: ['a']}
	cb := fn [v] () []string {
		return v.tags
	}
	first := cb()
	check(first == ['a'], 1)
	return cb()
}

fn case_w_part_item2(round int) {
	got := w_part_item2_f(round)
	check(got == ['a'], 2)
}
