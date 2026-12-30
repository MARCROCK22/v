module units

pub type Degree = f64

pub fn (a Degree) == (b Degree) bool {
	return int(a) == int(b)
}

pub fn same[T](a T, b T) bool {
	return a == b
}
