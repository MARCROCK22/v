fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) {
	println(wrap(x).repeat('a'))
}

fn main() {
	show(1)
}
