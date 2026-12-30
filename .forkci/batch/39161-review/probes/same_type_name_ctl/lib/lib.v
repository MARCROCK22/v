module lib

pub struct Point {
pub:
	n int
}

pub fn f[T](a T, b T) bool {
	c := a + b
	return typeof(c).name == typeof(a).name
}
