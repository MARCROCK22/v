module lib

import datatypes


pub fn used() int {
	return 1
}

pub fn unused(b ...datatypes.Stack[int]) int {
	return b[0].len()
}
