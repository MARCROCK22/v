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

type Any = Holder | int

fn main() {
	a := Any(Holder{Items{[1, 2]}})
	println(a == Any(Holder{Items{[1, 3]}}))
	println(a == Any(Holder{Items{[2]}}))
}
