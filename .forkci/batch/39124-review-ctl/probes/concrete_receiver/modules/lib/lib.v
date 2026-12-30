module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}
pub fn (b Box[int]) unused() int {
	return b.value
}
