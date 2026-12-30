module lib

pub struct Point {
pub:
	n int
}

pub fn f[T](a T, b T) []T {
	mut l := [b + b, a + a]
	l.sort()
	return l
}
