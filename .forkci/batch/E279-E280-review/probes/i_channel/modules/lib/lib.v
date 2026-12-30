module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub interface Source {
	size() int
	jobs(c chan Box[int])
}

pub fn unused(s Source) int {
	return s.size()
}
