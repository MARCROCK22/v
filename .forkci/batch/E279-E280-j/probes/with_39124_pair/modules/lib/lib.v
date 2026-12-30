module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub interface Source {
	get() (Box[int], int)
}

pub fn unused(s Source) int {
	b, n := s.get()
	return b.value + n
}
