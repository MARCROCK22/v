module other

import value { Box }

pub fn g() string {
	b := Box[int]{
		v: 1
	}
	text := b.k + '!'
	return '${text} ${b.k.len}'
}
