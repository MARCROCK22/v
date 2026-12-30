module units

pub type Degree = f64

pub fn options[T](a T, b T) bool {
	x := ?T(a)
	y := ?T(b)
	return x == y
}
