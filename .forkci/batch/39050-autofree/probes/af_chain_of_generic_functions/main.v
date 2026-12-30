fn wrap[T](x T) []T {
	return [x, x]
}

fn show[T](x T) string {
	return inner(x)
}

fn inner[T](y T) string {
	return wrap(y)[..1].str()
}

fn main() {
	println(show(1))
	println(show('a'))
}
