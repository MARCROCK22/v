module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub type Join = fn (n int, b ...Box[int]) int

pub fn unused(f Join) int {
	return f(1)
}
