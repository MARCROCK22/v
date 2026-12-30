struct Items {
mut:
	list []int
}

fn (items Items) [] (i int) int {
	return items.list[i]
}

fn (mut items Items) []= (i int, value int) {
	items.list[i] = value
}

struct Holder {
	items Items
}

fn (a Holder) == (b Holder) bool {
	mut x := Items{a.items.list.clone()}
	x[1] = b.items.list[1]
	return x.list == b.items.list
}

fn main() {
	a := Holder{Items{[1, 2]}}
	b := Holder{Items{[1, 3]}}
	c := Holder{Items{[2, 2]}}
	println(a in [b])
	println(a in [c])
}
