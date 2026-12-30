fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	println(wrap[int](1)[..1].str())
}
