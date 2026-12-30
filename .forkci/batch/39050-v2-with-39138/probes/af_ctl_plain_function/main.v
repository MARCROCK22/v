fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	println(wrap(1)[..1].str())
	println(wrap('a')[0].str())
}
