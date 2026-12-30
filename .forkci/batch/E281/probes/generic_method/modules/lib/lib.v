module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub:
	value T
}

pub fn (b Box[T]) get() T {
	// @LOCATION is the place
	return b.value
}
