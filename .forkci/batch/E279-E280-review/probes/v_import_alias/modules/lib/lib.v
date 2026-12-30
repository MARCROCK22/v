module lib

import datatypes as dt

pub fn used() int {
	return 1
}

pub fn unused(b ...dt.Stack[int]) int {
	return b[0].len()
}
