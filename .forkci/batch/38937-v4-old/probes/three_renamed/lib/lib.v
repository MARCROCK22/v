module lib

pub const size = 3

pub struct Circle {
pub:
	r int = 7
}

pub enum Kind {
	a
	b = 5
}

pub fn twice(n int) int {
	return n * 2
}

pub fn list() []int {
	return [1, 2]
}
