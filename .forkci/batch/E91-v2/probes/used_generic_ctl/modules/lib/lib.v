module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn three() Box[int] {
	return Box[int]{3}
}

pub fn used() int {
	return 1
}

pub fn unused() (Box[int], int) {
	return three(), 0
}
