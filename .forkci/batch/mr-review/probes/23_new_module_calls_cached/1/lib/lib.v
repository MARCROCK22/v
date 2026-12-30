module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub:
	value T
}

pub fn both() (int, u16) {
	return 1, 2
}

pub fn unused() (u16, i8) {
	return 1, 2
}
