module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	mut c := a + b
	c += b
	c -= a
	return c
}
