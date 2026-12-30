module other

import mid { Box }

pub fn g() string {
	b := Box[int]('second')
	return match b {
		string { b }
		else { 'other' }
	}
}

pub fn g2() string {
	b := Box[int](mid.A[int]{
		x: 4
	})
	return if b is string { 'text' } else { 'struct' }
}
