module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn unused(n int, b ...Box[int]) int {
	return b[0].value + b.len + n
}
