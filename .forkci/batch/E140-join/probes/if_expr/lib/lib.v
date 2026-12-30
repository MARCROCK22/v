module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	c := if true { a + b } else { a }
	return c - a
}
