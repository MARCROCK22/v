module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub struct S {}

pub fn S.unused() Box[int] {
	return Box[int]{3}
}
