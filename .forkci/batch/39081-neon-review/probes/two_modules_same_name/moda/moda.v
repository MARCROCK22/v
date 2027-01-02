module moda

pub type Id = int

pub fn (i Id) str() string {
	return 'a(${int(i)})'
}

pub fn same[T](x T) T {
	return x
}
