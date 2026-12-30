module lib

pub struct Point {
pub:
	n int
}

pub struct Box[T] {
pub:
	v T
}

pub fn f[T](a T, b T) Box[T] {
	return Box{
		v: a + b
	}
}
