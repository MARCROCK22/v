module mid

import value { Box }

pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub struct G[T] {
pub:
	b Pair[T, Box[int]]
}

pub fn n() int {
	return Box[int]{}.k
}
