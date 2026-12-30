module lib

pub struct Point {
pub:
	name string
}

pub fn (p Point) show() string {
	return 'lib'
}

pub fn f[T](a T, b T) string {
	c := a + b
	return c.show() + (a + b).show()
}
