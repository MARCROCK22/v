module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn (b Box[T]) unused() Box[Box[T]] {
	return Box[Box[T]]{b}
}
