module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub interface Base {
	get() Box[int]
}

pub interface Source {
	Base
	size() int
}

pub fn unused(s Source) int {
	return s.get().value
}
