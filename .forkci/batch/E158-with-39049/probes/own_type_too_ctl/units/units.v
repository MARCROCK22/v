module units

pub type Degree = f64

pub fn ops[T](a T, b T) string {
	return '${a == b} ${a != b} ${a < b} ${a > b} ${a <= b} ${a >= b}'
}

pub fn own(a Degree, b Degree) string {
	return ops(a, b)
}
