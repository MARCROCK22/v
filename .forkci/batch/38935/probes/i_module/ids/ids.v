module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn wrap[T](x T) []T {
	return [x]
}
