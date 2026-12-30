fn same[T](x T) T {
	return x
}

struct Item {
	n int
}

fn main() {
	a := [&Item{1}]
	x := same(a)[7] or { &Item{5} }
	println(x.n)
}
