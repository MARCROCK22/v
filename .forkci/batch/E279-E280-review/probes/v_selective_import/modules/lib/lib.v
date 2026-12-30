module lib

import datatypes { Stack }

pub fn used() int {
	return 1
}

pub fn unused(b ...Stack[int]) int {
	return b[0].len()
}
