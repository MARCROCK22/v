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
pub fn unused(t map[string][]Tree[int]) int {
	return t.len + 3
}
