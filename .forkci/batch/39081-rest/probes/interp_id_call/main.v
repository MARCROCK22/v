type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn same[T](x T) T {
	return x
}

fn main() {
	println('${same(Id(2))}')
}
