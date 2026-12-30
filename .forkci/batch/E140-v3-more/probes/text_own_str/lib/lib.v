module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) string {
	return '${a + b}|${b - a}'
}
