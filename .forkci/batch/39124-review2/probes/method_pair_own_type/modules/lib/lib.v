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

pub fn (s Shelf) unused() (Box[Shelf], Box[i64]) {
	return Box[Shelf]{Shelf{3}}, Box[i64]{0}
}
