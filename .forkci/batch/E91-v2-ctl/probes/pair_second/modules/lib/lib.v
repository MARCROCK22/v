module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn unused() (int, Box[int]) {
	return 2, Box[int]{1}
}
