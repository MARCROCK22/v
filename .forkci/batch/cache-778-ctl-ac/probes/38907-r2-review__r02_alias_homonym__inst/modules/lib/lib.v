module lib

pub type Deg = f64

pub fn (a Deg) == (b Deg) bool {
	return int(a) == int(b)
}

pub fn same[T](a T, b T) bool {
	return a == b
}
