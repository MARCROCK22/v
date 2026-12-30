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


fn id[T](a T) T {
	return a
}

pub fn eqc[T](a T, b T) bool {
	return id(a) == id(b)
}
