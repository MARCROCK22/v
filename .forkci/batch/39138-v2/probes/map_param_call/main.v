fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](items []T) {
	println(items.map(wrap(it).str()))
	println(items.map(same(it)).str())
}

fn main() {
	show([1, 2])
}
