module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub interface Source {
	get() Box[Box[int]]
}

pub fn unused(s Source) int {
	return s.get().value.value
}
