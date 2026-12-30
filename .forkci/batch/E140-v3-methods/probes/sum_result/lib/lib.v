module lib

pub struct Point {
pub:
	name string
}

pub struct Shape {
pub:
	size int
}

pub fn f[T](a T) string {
	c := a.shape()
	return c.describe()
}
