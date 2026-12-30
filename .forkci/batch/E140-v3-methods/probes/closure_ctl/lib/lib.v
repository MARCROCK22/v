module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	g := fn [a] [T]() T {
		return a.next()
	}
	return g[T]() + b
}
