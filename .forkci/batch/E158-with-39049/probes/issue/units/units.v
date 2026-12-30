module units

pub type Name = int

pub fn same[T](a T, b T) bool {
	return a == b
}

pub fn add[T](a T, b T) T {
	return a + b
}

pub fn has[T](list []T, x T) bool {
	return x in list
}
