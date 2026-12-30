module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	c := match a.x {
		1 { a.next() }
		else { b }
	}
	return c + b
}
