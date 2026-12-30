module lib

pub struct Point {
pub:
	name string
}

fn id[T](a T) T {
	return a
}

pub fn f[T](a T, b T) T {
	c := id(a) + id(b)
	return c - id(a)
}
