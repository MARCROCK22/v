module lib

pub struct Point[T] {
pub:
	name T
}

pub fn f[T](a T) T {
	c := a.next()
	return c.next()
}
