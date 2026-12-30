module maker

import value { Box }

pub struct S[T] {
pub:
	w T
	b Box[int] = Box[int]{
		v: 3
	}
}
