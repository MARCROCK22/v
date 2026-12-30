module lib

pub fn f[T](a T, b T) T {
	c := a + b
	d := c + a
	return d - b
}
