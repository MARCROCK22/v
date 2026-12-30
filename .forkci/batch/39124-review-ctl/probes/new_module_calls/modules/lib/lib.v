module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}
pub fn unused() (Box[int], int) {
	return Box[int]{1}, 2
}
