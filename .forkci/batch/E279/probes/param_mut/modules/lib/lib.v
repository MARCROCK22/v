module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub interface Source {
	size() int
	set(mut b Box[int])
}

pub fn unused(s Source) int {
	return s.size()
}
