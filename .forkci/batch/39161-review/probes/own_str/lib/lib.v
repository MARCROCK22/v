module lib

pub struct Point {
pub:
	n int
}

pub fn f[T](a T, b T) string {
	c := a + b
	return '${c} ${a + b} ${(c - a).str()}'
}
