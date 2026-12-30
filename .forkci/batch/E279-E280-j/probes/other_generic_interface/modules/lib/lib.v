module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub interface Source[T] {
	get() Box[T]
}

pub fn unused(s Source[int]) int {
	return s.get().value
}
