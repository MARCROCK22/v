module lib

import dep { Crate }

pub struct Bound[T] {
pub:
	proto T
}

pub struct Free {
pub:
	n int
}

pub fn pick[S, T](s S, _ T) T {
	b := s as Crate[T]
	return b.item
}
