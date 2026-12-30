module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](list []T) T {
	mut c := list[0] + list[1]
	for v in list[2..] {
		c = c + v
	}
	return c - list[0]
}
