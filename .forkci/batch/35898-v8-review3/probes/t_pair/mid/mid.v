module mid

import value { Value }

pub struct G[T] {
pub:
	p Pair[T] = Pair[T]{}
}

pub struct Pair[T] {
pub:
	a T
	n int = 6
}

pub fn text(v Value) string {
	return value.name(v)
}
