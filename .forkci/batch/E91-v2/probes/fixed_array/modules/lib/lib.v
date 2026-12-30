module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn unused() [2]Box[int] {
	return [Box[int]{1}, Box[int]{2}]!
}
