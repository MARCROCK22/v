module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) bool {
	c := a + b
	return c == a + b && c != a && a + b != b
}
