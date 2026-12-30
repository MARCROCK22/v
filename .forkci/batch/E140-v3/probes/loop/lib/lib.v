module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	mut c := a + b
	for _ in 0 .. 2 {
		c = c + b
	}
	return c
}
