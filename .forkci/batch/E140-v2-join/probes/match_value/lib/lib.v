module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) string {
	return match true {
		a + b == b { 'same' }
		else { 'other' }
	}
}
