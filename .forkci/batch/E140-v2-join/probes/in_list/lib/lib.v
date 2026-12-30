module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) bool {
	list := [a, b]
	return a + b in list
}
