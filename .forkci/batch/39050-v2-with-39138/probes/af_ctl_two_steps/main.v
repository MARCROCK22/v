fn wrap[T](x T) []T {
	return [x, x]
}

fn show[T](x T) string {
	y := wrap(x)
	return y[..1].str() + y[0].str()
}

fn main() {
	println(show(1))
	println(show('a'))
}
