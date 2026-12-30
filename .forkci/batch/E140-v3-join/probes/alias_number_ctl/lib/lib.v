module lib

pub struct Point {
pub:
	name string
}

pub type Label = int

pub fn f[T](a T) string {
	c := a.label()
	return c + '!'
}
