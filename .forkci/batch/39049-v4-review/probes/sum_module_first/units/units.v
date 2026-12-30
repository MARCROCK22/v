module units

pub struct Thing {
pub:
	n int
}

pub type Value = Thing | int

pub fn (a Value) == (b Value) bool {
	return true
}

pub struct Pair[T] {
pub:
	a T
	b T
}

pub fn same[T](a T, b T) bool {
	return a == b
}

pub fn same_pairs[T](a T, b T) bool {
	return Pair[T]{a, b} == Pair[T]{b, a}
}

pub fn count[T](list []T, x T) int {
	return list.filter(it == x).len
}
