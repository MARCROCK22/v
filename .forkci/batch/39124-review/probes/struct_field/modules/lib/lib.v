module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub struct Holder {
pub:
	b Box[int]
}
