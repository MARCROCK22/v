module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	c := ?T(a + b)
	return c or { a }
}
