fn wrap[T](x T) []T {
	return [x, x]
}

fn show[T](x T) int {
	return wrap(x)[..1].len
}

fn main() {
	println(show(1))
	println(show('a'))
}
