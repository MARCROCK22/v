module units

pub struct Thing {
pub:
	n int
}

pub type Value = Thing | string

pub fn (a Value) == (b Value) bool {
	return (a is string) == (b is string)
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


pub struct Pair[T] {
pub:
	a T
	b T
}

pub fn (p Pair[T]) equal() bool {
	return p.a == p.b
}
