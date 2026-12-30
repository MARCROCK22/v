module units

pub type Degree = f64

pub fn keyed[T](a T, b T) int {
	m := {
		a: 1
		b: 2
	}
	return m[b]
}
