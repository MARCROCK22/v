module lib

pub struct Point {
pub:
	name string
}

pub type Label = string

pub fn f[T](a T) string {
	c := a.labels()
	return c[0] + '!'
}
