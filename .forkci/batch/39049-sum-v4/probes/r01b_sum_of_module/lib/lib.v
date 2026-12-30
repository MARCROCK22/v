module lib

pub struct A {
pub:
	n int
}

pub type Val = A | string

pub fn (a Val) == (b Val) bool {
	return (a is string) == (b is string)
}

pub fn same[T](a T, b T) bool {
	return a == b
}
