module units

pub type Degree = f64

pub fn has[T](a T, b T, x T) bool {
	return x in [a, b]
}
