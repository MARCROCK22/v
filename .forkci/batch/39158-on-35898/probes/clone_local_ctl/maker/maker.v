module maker

import value { Box }

pub fn pick[T](v T) T {
	b := Box[T]{
		v: v
	}
	return b.v
}
