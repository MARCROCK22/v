fn wrap[T](x T) []T {
	return [x, x]
}

fn show[T](x T) T {
	return wrap(x)[9] or { x }
}

fn main() {
	println(show(1))
	println(show('a'))
}
