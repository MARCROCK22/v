module lib

pub fn f[T](a T, b T) T {
	c := if a == b { a } else { a + b }
	return c - a
}
