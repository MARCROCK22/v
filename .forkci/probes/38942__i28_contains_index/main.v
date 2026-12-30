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

fn main() {
	list := [Holder{Items{[2]}}, Holder{Items{[1, 3]}}]
	println(list.contains(Holder{Items{[1, 2]}}))
	println(list.index(Holder{Items{[1, 2]}}))
}
