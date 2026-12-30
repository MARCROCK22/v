module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn unused() fn () Box[int] {
	return fn () Box[int] {
		return Box[int]{3}
	}
}
