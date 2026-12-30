module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) int {
	return (a.maybe() or { b }).x
}
