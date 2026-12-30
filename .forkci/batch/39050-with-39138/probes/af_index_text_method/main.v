fn wrap[T](x T) []T {
	return [x, x]
}

fn show[T](x T) string {
	return wrap(x.str())[0].to_upper()
}

fn main() {
	println(show(1))
	println(show('a'))
}
