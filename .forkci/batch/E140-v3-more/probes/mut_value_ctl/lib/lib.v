module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	mut c := a + b
	c = c + a
	c -= b
	return c
}
