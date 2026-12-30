fn wrap[T](x T) []T {
	return [x, x]
}

fn show[T](x T) string {
	return (wrap(x)[5..7] or { [x] }).str()
}

fn main() {
	println(show(1))
	println(show('a'))
}
