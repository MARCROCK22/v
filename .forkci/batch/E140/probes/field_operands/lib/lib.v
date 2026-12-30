module lib

pub struct Point {
pub:
	name string
}

pub struct Pair[T] {
pub:
	a T
	b T
}

pub fn (p Pair[T]) gap() T {
	c := p.a + p.b
	return c - p.a
}
