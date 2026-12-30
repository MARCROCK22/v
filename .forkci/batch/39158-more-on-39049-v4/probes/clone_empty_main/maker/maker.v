module maker

import value { Box }

pub fn pick[T](v T) T {
	l := []Box[T]{len: 1}
	if l[0].z == 0.5 {
		return v
	}
	return l[0].v
}
