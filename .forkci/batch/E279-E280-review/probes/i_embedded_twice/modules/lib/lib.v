module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub interface Base {
	get() Box[int]
}

pub interface Middle {
	Base
	size() int
}

pub interface Source {
	Middle
	name() string
}

pub fn unused(s Source) int {
	return s.get().value
}
