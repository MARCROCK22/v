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

pub fn unused() (Box[S], int) {
	return Box[S]{S{1}}, 2
}
