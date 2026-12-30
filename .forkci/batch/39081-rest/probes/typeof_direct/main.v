type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn same[T](x T) T {
	return x
}

fn main() {
	println(typeof(same(Id(2))).name)
}
