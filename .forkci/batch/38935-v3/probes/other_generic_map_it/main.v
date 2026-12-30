fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	println(wrap(1).map([it]))
}
