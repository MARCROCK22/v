module lib

import datatypes as dt

pub fn used() int {
	return 1
}

pub interface Source {
	get() dt.Stack[int]
}

pub fn unused(s Source) int {
	return s.get().len()
}
