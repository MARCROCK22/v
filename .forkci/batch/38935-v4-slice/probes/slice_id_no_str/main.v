type Id = int

fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	println('${wrap(Id(1))[..1]}')
}
