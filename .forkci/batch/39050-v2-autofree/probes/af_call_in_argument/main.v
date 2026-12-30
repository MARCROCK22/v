fn wrap[T](x T) []T {
	return [x, x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) string {
	return same(wrap(x)[..1].str())
}

fn main() {
	println(show(1))
	println(show('a'))
}
