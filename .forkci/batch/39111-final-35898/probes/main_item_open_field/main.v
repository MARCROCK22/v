import mid

struct Item {
	q int
}

struct Hold[T] {
	p mid.Pair[T, Item]
}

fn (h Hold[T]) q() int {
	return h.p.b.q + mid.second(h.p).q
}

fn main() {
	h := Hold[int]{ p: mid.Pair[int, Item]{ a: 1, b: Item{ q: 4 } } }
	o := mid.Own[int]{ p: mid.Pair[int, mid.Item]{ a: 1, b: mid.Item{ id: 7 } } }
	println('${h.p.b.q} ${h.q()} ${o.p.b.id}')
}
