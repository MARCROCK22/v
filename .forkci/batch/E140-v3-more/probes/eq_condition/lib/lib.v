module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) string {
	if a + b == b {
		return 'same'
	}
	return 'other'
}
