fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](items []T) {
	for y in items {
		println(wrap(y).str())
		println(same(y).str())
	}
}

fn main() {
	show([1, 2])
	show([true])
}
