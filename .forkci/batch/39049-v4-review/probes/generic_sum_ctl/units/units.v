module units

pub struct Nothing {}

pub type Maybe[T] = Nothing | T

pub fn same[T](a T, b T) bool {
	return a == b
}
