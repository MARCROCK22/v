struct Items {
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

struct Holder {
	items Items
}

fn (a Holder) < (b Holder) bool {
	return a.items[0] < b.items[0]
}

fn main() {
	mut list := [Holder{Items{[3]}}, Holder{Items{[1]}}]
	list.sort()
	println(list[0].items.list)
}
