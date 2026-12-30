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

fn store[T](mut x T) {
	x[0] = 5
}

fn (a Holder) == (b Holder) bool {
	mut left := Items{a.items.list.clone()}
	store(mut left)
	return left.list[1] == b.items.list[1]
}

fn main() {
	a := Holder{Items{[1, 2]}}
	println(a in [Holder{Items{[3, 2]}}])
	println(a in [Holder{Items{[1, 3]}}])
}
