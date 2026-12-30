module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}
pub fn Box.unused[T](v T) Box[T] {
	return Box[T]{v}
}
