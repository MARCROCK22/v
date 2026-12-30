module mid

import value { Box }

pub struct G[T] {
pub:
	b Box[T]
}

pub fn make[T](v T) G[T] {
	b := Box[T]{
		v: v
	}
	return G[T]{
		b: b
	}
}
