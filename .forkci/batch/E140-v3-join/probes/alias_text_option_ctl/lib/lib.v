module lib

pub struct Point {
pub:
	name string
}

pub type Label = string

pub fn f[T](a T) string {
	c := a.no_label() or { return 'none' }
	return c + '!'
}
