module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	return g(a + b, b - a)
}

fn g[T](a T, b T) T {
	c := a + b
	return c
}
