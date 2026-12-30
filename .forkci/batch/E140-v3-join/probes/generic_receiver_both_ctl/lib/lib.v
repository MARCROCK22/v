module lib

pub struct Spot[T] {
pub:
	name T
}

pub fn f[T](a T) T {
	c := a.next()
	return c.next()
}
