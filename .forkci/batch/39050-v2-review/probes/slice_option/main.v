fn wrap[T](x T) ?[]T {
	return [x, x]
}

fn main() {
	println((wrap(1) or { [] })[..1].str())
}
