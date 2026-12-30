module lib

import deep

pub fn used() int {
	return 1
}

pub fn unused() (deep.Cell[int], int) {
	return deep.Cell[int]{1}, 2
}
