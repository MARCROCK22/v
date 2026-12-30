fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	list := [1, 2]
	println('${wrap(list)[..1]}')
}
