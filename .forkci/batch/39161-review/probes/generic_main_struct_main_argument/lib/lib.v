module lib

pub struct Point {
pub:
	n int
}

pub struct Item {
pub:
	n int
}

pub fn f[T](a T, b T) T {
	c := a + b
	return c - a
}
