module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	l := a.pair()
	return l[0] + l[1]
}
