module lib

pub fn f[T](a T, b T) T {
	mut c := a + b
	c = c + a
	c += a
	return c
}
