module mid

import value { Box }

pub struct G[T] {
pub:
	b Box[T]
}

pub fn (g G[T]) k() int {
	return g.b.k
}
