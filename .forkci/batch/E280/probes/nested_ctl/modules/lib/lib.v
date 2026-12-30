module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn unused(b ...Box[Box[int]]) int {
	return b[0].value.value
}
