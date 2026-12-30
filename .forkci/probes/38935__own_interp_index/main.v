type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn list[T](x T) []T {
	return [x, x]
}

fn main() {
	println('${list(list(Id(1))[0])}')
}
