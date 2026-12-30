module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn same[T](x T) T {
	return x
}

pub fn show() {
	println(same(Id(1)))
}
