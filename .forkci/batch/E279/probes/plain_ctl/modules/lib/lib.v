module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub interface Source {
	get() int
}

pub fn unused(s Source) int {
	return s.get()
}
