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

pub fn unused(b ...Tree[int]) int {
	x := b[0]
	y := [x]
	return y.len
}
