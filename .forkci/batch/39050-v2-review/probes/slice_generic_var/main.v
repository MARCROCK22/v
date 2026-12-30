fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	x := wrap(1)[..1]
	println(x.str())
}
