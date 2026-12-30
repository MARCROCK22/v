fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	println(wrap(1.5)[..1].str())
}
