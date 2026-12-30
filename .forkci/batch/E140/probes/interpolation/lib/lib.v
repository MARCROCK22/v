module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) string {
	c := a + b
	return '${c - a}|${a + b}'
}
