module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}
pub fn unused() (Box[int], int) {
	f := fn () int {
		return 1
	}
	return Box[int]{f()}, 2
}
