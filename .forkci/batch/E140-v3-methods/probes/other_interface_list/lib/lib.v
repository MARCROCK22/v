module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T) int {
	l := [a]
	return l[0].area()
}
