module lib

pub struct Box[T] {
pub mut:
	value T
}

pub struct Item {
pub:
	n int
}

pub fn used() int {
	return 1
}

pub fn unused() Box[Item] {
	return Box[Item]{Item{3}}
}
