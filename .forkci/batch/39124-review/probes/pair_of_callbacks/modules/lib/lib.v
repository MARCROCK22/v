module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}
pub fn unused() (fn (Box[int]) int, int) {
	return fn (b Box[int]) int {
		return b.value
	}, 1
}
