module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub interface Reader[T] {
	read() Box[T]
}

pub interface Source {
	size() int
	handle(r Reader[int]) int
}

pub fn unused(s Source) int {
	return s.size()
}
