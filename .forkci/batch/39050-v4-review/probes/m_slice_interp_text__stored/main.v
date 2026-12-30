fn same[T](x T) T {
	return x
}

fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	list := wrap(1)
	println('a ${list[..1]} b')
}
