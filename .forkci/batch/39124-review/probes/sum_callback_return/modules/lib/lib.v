module lib

pub fn used() int {
	return 1
}

pub struct Empty {}

pub struct Node[T] {
pub:
	value T
}

pub type Tree[T] = Empty | Node[T]
pub fn unused() fn () Tree[int] {
	return fn () Tree[int] {
		return Tree[int](Node[int]{3})
	}
}
