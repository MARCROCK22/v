module units

pub struct Thing {
pub:
	n int
}

pub type Value = Thing | string


pub fn same[T](a T, b T) bool {
	return a == b
}

pub fn differ[T](a T, b T) bool {
	return a != b
}

