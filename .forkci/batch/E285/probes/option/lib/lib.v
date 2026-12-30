module lib

pub fn f[T](a T, b T) T {
	c := ?T(a + b)
	d := c or { a }
	return d - a
}
