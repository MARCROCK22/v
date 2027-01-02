fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap(same(x)).str())
	println(same(wrap(x)).str())
	println(wrap(wrap(x)).str())
}

fn main() {
	show(1)
	show(true)
}
