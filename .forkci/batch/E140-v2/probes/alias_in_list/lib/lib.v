module lib

pub struct Label {
pub:
	n int
}

pub fn f[T](a T, b T) int {
	c := a * b
	d := c[1] - c[0]
	return d.x + c.len
}
