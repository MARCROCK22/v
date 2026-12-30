import mid

struct Item {
	q int
}

fn outer[T](x T) int {
	p := mid.mk(x, Item{ q: 4 })
	return p.b.q + mid.second(p).q
}

fn main() {
	println(outer(1))
	println(outer('a'))
}
