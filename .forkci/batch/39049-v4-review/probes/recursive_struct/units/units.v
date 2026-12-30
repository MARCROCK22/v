module units

pub struct Node {
pub:
	n    int
	kids []Node
}

pub fn (a Node) == (b Node) bool {
	return true
}

pub fn same[T](a T, b T) bool {
	return a == b
}

pub fn has[T](list []T, x T) bool {
	return x in list
}
