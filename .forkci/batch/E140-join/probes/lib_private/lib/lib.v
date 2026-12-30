module lib

struct Point {
	name string
}

pub fn name() string {
	return Point{'n'}.name
}

pub fn f[T](a T, b T) T {
	c := a + b
	return c - a
}
