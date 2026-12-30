module other

import mid { Box }

pub fn zero[T]() T {
	return T{}
}

pub fn g() bool {
	b := Box[int]('x')
	return b is string
}
