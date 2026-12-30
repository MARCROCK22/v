module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn unused[T](b ...Box[T]) int {
	return b.len
}
