fn wrap[T](x T) []T {
	return [x, x]
}

fn show[T](x T) string {
	s := wrap(x)[..1].str()
	return s
}

fn main() {
	println(show(1))
	println(show('a'))
}
