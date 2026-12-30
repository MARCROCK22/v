module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) []T {
	mut list := [a + b, a]
	list << a + b
	return list
}
