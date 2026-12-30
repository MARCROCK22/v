module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}
pub fn unused() (Box[Box[int]], &Box[i8]) {
	return Box[Box[int]]{Box[int]{2}}, &Box[i8]{1}
}
