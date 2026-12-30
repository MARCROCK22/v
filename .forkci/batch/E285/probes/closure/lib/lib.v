module lib

pub fn f[T](a T, b T) T {
	c := a + b
	g := fn [c] (x T) T {
		return c - x
	}
	return g(a)
}
