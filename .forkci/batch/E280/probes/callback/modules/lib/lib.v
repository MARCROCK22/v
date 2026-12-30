module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn unused(f fn (b ...Box[int]) int) int {
	return f()
}
