module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	c := a + b
	g := fn [c, a] () T {
		return c - a
	}
	return g()
}
