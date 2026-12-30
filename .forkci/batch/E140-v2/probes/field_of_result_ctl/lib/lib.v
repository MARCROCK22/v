module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) int {
	c := a + b
	return c.x + (a + b).x
}
