fn show[T](value T) string {
	return 'v${value}'
}

struct Items {
	list []int
}

fn (items Items) [] (i int) string {
	return show(items.list[i])
}

struct Holder {
	items Items
}

fn (a Holder) == (b Holder) bool {
	return a.items[0] == b.items[0]
}

fn main() {
	a := Holder{Items{[1, 2]}}
	b := Holder{Items{[1, 3]}}
	c := Holder{Items{[2, 2]}}
	println(a in [b])
	println(a in [c])
}
