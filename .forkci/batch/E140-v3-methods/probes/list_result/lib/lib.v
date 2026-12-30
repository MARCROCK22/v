module lib

pub struct Point {
pub:
	name string
}

pub fn f[T](a T, b T) int {
	mut n := 0
	for p in a.pair() {
		q := p + b
		n += q.x
	}
	return n
}
