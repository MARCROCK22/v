module main

fn case_plain_two_items(round int) {
	s := 'r${round}'
	a := Item{
		name: s
	}
	b := Item{
		name: s
	}
	check(a.name.len + b.name.len == 4, 1)
}
