struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

struct Holder {
	items Items
}

fn (a Holder) == (b Holder) bool {
	return a.items[0] == b.items[0]
}

fn test_a() {
	holder := Holder{Items{[1, 2]}}
	assert holder in [Holder{Items{[3]}}, Holder{Items{[1, 3]}}]
	others := [Holder{Items{[3]}}, Holder{Items{[1, 4]}}]
	assert others.index(holder) == 1
}
