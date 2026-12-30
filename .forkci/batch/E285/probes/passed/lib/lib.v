module lib

pub fn f[T](a T, b T) T {
	c := a + b
	return g(c, a)
}

fn g[T](a T, b T) T {
	return a - b
}
