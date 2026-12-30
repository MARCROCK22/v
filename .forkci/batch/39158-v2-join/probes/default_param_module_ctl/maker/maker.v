module maker

import value { Box }

pub struct S[T] {
pub:
	w T
	b Box[T] = Box[T]{
		z: 1.5
	}
}
