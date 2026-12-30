module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	c := if a.x == b.x { b.next() } else { a.next() }
	return c + b
}
