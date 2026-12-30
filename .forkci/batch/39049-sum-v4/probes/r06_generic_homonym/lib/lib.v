module lib

pub struct Box[T] {
pub:
	k T
	n int
}

pub fn (a Box[T]) == (b Box[T]) bool {
	return a.k == b.k
}

pub fn same[T](a T, b T) bool {
	return a == b
}
