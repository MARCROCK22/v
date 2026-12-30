module lib

pub struct Holder[T] {
pub mut:
	v T
}

pub fn zero[T]() T {
	return T{}
}
