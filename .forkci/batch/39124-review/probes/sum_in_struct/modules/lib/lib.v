module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub struct Empty {}

pub struct Node[T] {
pub:
	value T
}

pub type Tree[T] = Empty | Node[T]
pub fn unused() Box[Tree[int]] {
	return Box[Tree[int]]{Tree[int](Node[int]{3})}
}
