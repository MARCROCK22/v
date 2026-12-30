module units

pub struct Box[T] {
pub:
	key  T
	size int
}

pub fn (a Box[T]) == (b Box[T]) bool {
	return a.key == b.key
}

pub fn same[T](a T, b T) bool {
	return a == b
}

pub fn differ[T](a T, b T) bool {
	return a != b
}

pub fn has[T](list []T, x T) string {
	return '${x in list} ${list.contains(x)} ${list.index(x)} ${x !in list}'
}


pub fn run() bool {
	return Box[int]{1, 1} == Box[int]{1, 2}
}
