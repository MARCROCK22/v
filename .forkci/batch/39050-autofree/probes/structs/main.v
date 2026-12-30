fn same[T](x T) T {
	return x
}

struct Item {
	n int
}

fn main() {
	a := [Item{1}]
	println((same(a)[7] or { Item{5} }).n)
	println((same(a)[0] or { Item{5} }).n)
}
