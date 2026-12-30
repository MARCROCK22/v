module lib

pub struct Thing {
pub:
	x int
}

pub struct Box[T] {
pub:
	value T
	n     int
}

pub fn make[T]() T {
	return T{}
}

pub fn name_of[T]() string {
	return T.name
}
