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
	b1 := Box[T]{
		v: a + b
	}
	return Box[T]{
		v: b1.v - a
	}
}
