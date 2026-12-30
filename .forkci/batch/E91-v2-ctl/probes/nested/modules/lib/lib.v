module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn unused() Box[Box[int]] {
	return Box[Box[int]]{Box[int]{3}}
}
