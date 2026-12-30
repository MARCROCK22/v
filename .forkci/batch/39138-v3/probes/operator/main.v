fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println((same(x) + same(x)).str())
	println(wrap(x + x).str())
}

fn main() {
	show(1)
	show(1.25)
}
