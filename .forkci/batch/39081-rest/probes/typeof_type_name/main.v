type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn same[T](x T) T {
	return x
}

fn name[T](_ T) string {
	return T.name
}

fn main() {
	x := same(Id(2))
	println(name(x))
	println(name(same(Id(2))))
}
