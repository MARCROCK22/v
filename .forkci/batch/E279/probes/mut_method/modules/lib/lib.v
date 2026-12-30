module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub interface Source {
mut:
	next() ?Box[int]
}

pub fn unused(mut s Source) int {
	b := s.next() or { return 0 }
	return b.value
}
