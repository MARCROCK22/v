struct Items[T] {
	list []T
}

fn (items Items[T]) [] (i int) T {
	return items.list[i]
}

struct Holder {
	items Items[int]
}

fn (a Holder) == (b Holder) bool {
	return a.items[0] == b.items[0]
}

fn main() {
	a := Holder{Items[int]{[1]}}
	println(a in [Holder{Items[int]{[1]}}])
	println(a in [Holder{Items[int]{[2]}}])
}
