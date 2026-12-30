module units

pub struct Box[T] {
pub:
	key  T
	size int
}

pub fn (a Box[T]) == (b Box[T]) bool {
	return a.key == b.key
}

pub fn (a Box[T]) + (b Box[T]) Box[T] {
	return Box[T]{a.key + b.key, a.size}
}

pub fn (a Box[T]) twice() Box[T] {
	return a + a
}

pub fn (a Box[T]) like(b Box[T]) bool {
	return a == b
}

pub fn wrap[T](a T, b T) bool {
	return Box[T]{a, 1} == Box[T]{b, 2}
}

pub fn found[T](a T, b T) bool {
	return Box[T]{a, 1} in [Box[T]{b, 2}]
}

pub fn same[T](a T, b T) bool {
	return a == b
}
