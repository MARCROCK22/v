module other

import mid { Box }

pub fn g() string {
	b := Box[int](mid.A[int]{
		x: 4
	})
	return 'x ${b.x}'
}

pub fn g2() string {
	b := Box[int]{
		x: 5
	}
	return 'x ${b.x}'
}
