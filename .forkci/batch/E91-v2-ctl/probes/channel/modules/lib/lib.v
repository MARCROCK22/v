module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn unused() chan Box[int] {
	c := chan Box[int]{cap: 1}
	c <- Box[int]{3}
	return c
}
