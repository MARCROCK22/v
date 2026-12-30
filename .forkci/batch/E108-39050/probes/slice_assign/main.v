fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	s := wrap(1)[..1].str()
	println(s)
}
