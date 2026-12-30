module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	x := ?T(a + b)
	return x or { a }
}
