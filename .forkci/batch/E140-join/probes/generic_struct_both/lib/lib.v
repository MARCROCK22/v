module lib

pub struct Point[T] {
pub:
	name T
}

pub fn f[T](a T, b T) T {
	c := a + b
	return c - a
}
