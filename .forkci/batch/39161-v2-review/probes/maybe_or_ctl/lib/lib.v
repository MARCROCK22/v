module lib

pub struct Spot {
pub:
	name string
}

pub fn f[T](a T, b T) int {
	c := a.maybe() or { b }
	d := c + b
	return d.x
}
