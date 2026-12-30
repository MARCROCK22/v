module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub struct Shelf {
pub:
	n int
}

pub fn (s Shelf) unused() (Shelf, int) {
	return Shelf{1}, 2
}
