module units

pub struct Box[T] {
pub:
	key  T
	size int
}


pub fn same[T](a T, b T) bool {
	return a == b
}

pub fn differ[T](a T, b T) bool {
	return a != b
}

