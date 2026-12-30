module lib

import dep as dd

pub struct Bound[T] {
pub:
	proto T
}

pub struct Free {
pub:
	n int
}

pub fn pick[S, T](s S, _ T) T {
	b := s as dd.Crate[T]
	return b.item
}
