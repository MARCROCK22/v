module lib

pub struct Box[T] {
pub mut:
	value T
}

pub type IntBox = Box[int]

pub fn used() int {
	return 1
}

pub fn unused(b ...IntBox) int {
	return b[0].value + b.len
}
