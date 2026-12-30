fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn show[T](x T) string {
	return wrap(x).str()
}

fn main() {
	println(show(1))
	println(show('a'))
}
