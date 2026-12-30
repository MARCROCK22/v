module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) int {
	if c := a.maybe() {
		d := c + b
		return d.x
	}
	return 0
}
