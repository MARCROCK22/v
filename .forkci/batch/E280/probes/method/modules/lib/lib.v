module lib

pub struct Box[T] {
pub mut:
	value T
}

pub struct S {}

pub fn used() int {
	return 1
}

pub fn (s S) unused(b ...Box[int]) int {
	return b[0].value + b.len
}
