fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	println(wrap(1)[..1].map(it + 1))
}
