module lib

pub struct Empty {}

pub struct Node[T] {
pub:
	value T
}

pub type Tree[T] = Empty | Node[T]

pub fn used() int {
	return 1
}

pub fn unused() (Tree[int], int) {
	return Tree[int](Node[int]{1}), 2
}
