module lib

pub struct Point {
pub:
	n int
}

pub struct Pair[T] {
pub:
	a T
	b T
}

pub fn (p Pair[T]) diff() T {
	c := p.a + p.b
	return c - p.a
}
