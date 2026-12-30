module mid

import value { Box }

pub struct G[T] {
pub:
	b Box[T]
}

pub fn (g G[T]) get() Box[T] {
	return g.b
}

pub fn (mut g G[T]) sum(b Box[T]) int {
	return b.k + g.b.k - 6
}
