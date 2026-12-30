module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub:
	value T
}

pub fn pair[T](x T) (Box[T], int) {
	return Box[T]{x}, 2
}
