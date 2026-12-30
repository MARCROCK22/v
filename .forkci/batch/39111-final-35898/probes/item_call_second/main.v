import mid

struct Item {
	q int
}

fn outer[T](x T) int {
	p := mid.mk(x, Item{ q: 4 })
	return mid.second(p).q
}

fn main() {
	println(outer(1))
}
