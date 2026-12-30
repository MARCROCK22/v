module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	if c := a.maybe() {
		return c
	} else {
		return b
	}
}
