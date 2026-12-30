module lib

pub struct Point {
pub:
	n int
}

fn maybe[T](x T, ok bool) ?T {
	if !ok {
		return none
	}
	return x
}

pub fn f[T](a T, b T) T {
	c := maybe(a + b, true) or { a }
	d := maybe(a, false) or { a + b }
	return c + d - a
}
