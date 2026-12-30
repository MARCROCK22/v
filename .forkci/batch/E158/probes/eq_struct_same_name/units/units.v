module units

pub type Degree = f64

pub struct Pos {
	z string
}

pub fn same[T](a T, b T) bool {
	return a == b
}
