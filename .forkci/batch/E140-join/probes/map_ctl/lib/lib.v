module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	m := {
		'k': a + b
	}
	return m['k']
}
