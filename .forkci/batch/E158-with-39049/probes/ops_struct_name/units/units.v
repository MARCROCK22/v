module units

pub struct Degree {
pub:
	n int
}

pub fn ops[T](a T, b T) string {
	return '${a == b} ${a != b} ${a < b} ${a > b} ${a <= b} ${a >= b}'
}
