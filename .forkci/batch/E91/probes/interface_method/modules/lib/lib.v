module lib

pub struct Box[T] {
pub mut:
	value T
}

pub interface Source {
	get() Box[int]
}

pub struct S {}

pub fn (s S) get() Box[int] {
	return Box[int]{3}
}

pub fn used() int {
	return 1
}

pub fn unused(s Source) int {
	return s.get().value
}
