fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	x := wrap(1)
	println(x[..1].str())
}
