module lib

pub struct Two[A, B] {
pub:
	a A
	b B
}

pub fn used() int {
	return 1
}

pub fn unused() (Two[int, string], int) {
	return Two[int, string]{1, 'a'}, 1
}
