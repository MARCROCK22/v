module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	mut c := a
	c.grow()
	d := c.next()
	return d + b
}
