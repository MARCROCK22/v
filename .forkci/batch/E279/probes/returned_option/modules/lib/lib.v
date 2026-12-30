module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub interface Source {
	get() ?Box[int]
}

pub fn unused(s Source) int {
	b := s.get() or { return 0 }
	return b.value
}
