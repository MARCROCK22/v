import mid

struct Item {
	q int
}

fn outer[T](x T) int {
	p := mid.mk[T, Item](x, Item{ q: 4 })
	return p.b.q + mid.second[T, Item](p).q
}

fn main() {
	println(outer(1))
}
