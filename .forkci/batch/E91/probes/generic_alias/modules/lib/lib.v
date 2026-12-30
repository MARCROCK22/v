module lib

pub struct Two[A, B] {
pub:
	a A
	b B
}

pub type Row[T] = Two[T, T]

pub fn used() int {
	return 1
}

pub fn unused() Row[int] {
	return Two[int, int]{1, 2}
}
