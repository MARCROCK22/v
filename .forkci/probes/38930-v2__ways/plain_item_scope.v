module main

fn case_plain_item_scope(round int) {
	s := 'r${round}'
	if round >= 0 {
		a := Item{
			name: s
		}
		check(a.name.len == 2, 1)
	}
	check(s == 'r${round}', 2)
}
