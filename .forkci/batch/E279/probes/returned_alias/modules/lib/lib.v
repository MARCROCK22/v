module lib

pub struct Box[T] {
pub mut:
	value T
}

pub type IntBox = Box[int]

pub fn used() int {
	return 1
}

pub interface Source {
	get() IntBox
}

pub fn unused(s Source) int {
	return s.get().value
}
