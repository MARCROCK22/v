module units

pub enum Degree {
	low
	high
}

pub fn ops[T](a T, b T) string {
	return '${a == b} ${a != b} ${a < b} ${a > b} ${a <= b} ${a >= b}'
}
