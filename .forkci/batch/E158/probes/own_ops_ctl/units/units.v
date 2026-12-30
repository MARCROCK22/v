module units

pub type Degree = f64

pub fn ops[T](a T, b T) string {
	return '${a == b} ${a != b} ${a < b} ${a > b} ${a <= b} ${a >= b}'
}
