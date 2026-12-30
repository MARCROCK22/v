module lib

pub struct Maker[T] {
pub:
	value T
}

pub fn (m Maker[T]) make() T {
	return T{}
}
