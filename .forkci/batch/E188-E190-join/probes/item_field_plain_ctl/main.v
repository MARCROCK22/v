import mid

struct Item {
	q int
}

struct Hold[T] {
	p mid.Pair[T, Item]
}

fn (h Hold[T]) q() int {
	return 1
}

fn main() {
	h := Hold[int]{ p: mid.Pair[int, Item]{ a: 1, b: Item{ q: 4 } } }
	println(h.p.b.q)
	println(mid.second(h.p).q)
}
