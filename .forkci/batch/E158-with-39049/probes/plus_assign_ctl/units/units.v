module units

pub type Degree = f64

pub fn join[T](a T, b T) T {
	mut sum := a
	sum += b
	return sum
}
