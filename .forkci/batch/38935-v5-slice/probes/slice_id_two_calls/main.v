type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	println('${wrap(Id(1))}')
	println('${wrap(Id(1))[..1]}')
}
