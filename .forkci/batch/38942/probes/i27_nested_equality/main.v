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

struct Box {
	holder Holder
}

fn main() {
	a := Box{Holder{Items{[1, 2]}}}
	println(a == Box{Holder{Items{[1, 3]}}})
	println([a] == [Box{Holder{Items{[2]}}}])
}
