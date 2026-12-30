fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	println(typeof(wrap(1)[..1]).name)
}
