module other

import mid { Box }

pub fn g() bool {
	b := Box[int](mid.A[int]{
		x: 4
	})
	return b.x == 4
}
