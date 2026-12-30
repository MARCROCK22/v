module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub interface Source {
	get() [2]Box[int]
}

pub fn unused(s Source) int {
	return s.get()[1].value
}
