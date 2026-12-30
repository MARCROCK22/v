module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}
pub fn (b Box[int]) unused() (Box[string], int) {
	return Box[string]{'a'}, b.value - 1
}
