module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub interface Source[T] {
	get() Box[int]
	key() T
}

pub fn unused(s Source[string]) int {
	return s.get().value + s.key().len
}
