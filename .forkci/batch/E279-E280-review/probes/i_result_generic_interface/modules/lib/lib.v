module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub interface Reader[T] {
	read() T
}

pub interface Source {
	reader() Reader[Box[int]]
}

pub fn unused(s Source) int {
	return s.reader().read().value
}
