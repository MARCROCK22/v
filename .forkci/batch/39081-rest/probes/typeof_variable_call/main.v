type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn same[T](x T) T {
	return x
}

fn main() {
	x := same(Id(2))
	println(typeof(x).name)
}
