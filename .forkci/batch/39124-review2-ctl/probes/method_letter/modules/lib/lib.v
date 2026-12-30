module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub struct S {
pub:
	n int
}

pub fn (s S) unused() Box[S] {
	return Box[S]{S{3}}
}
