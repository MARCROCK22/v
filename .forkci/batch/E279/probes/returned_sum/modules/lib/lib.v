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

pub interface Source {
	get() Tree[int]
}

pub fn unused(s Source) bool {
	return s.get() is Empty
}
