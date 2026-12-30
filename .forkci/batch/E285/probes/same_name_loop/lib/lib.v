module lib

pub struct Money {
pub:
	name string
}

pub fn f[T](a T, b T) T {
	mut c := a
	for _ in 0 .. 2 {
		c = c + b
	}
	return c - a
}
