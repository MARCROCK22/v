module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	c := a.maybe() or { b }
	return c + b
}
