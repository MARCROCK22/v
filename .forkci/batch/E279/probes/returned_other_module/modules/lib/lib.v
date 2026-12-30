module lib

import datatypes


pub fn used() int {
	return 1
}

pub interface Source {
	get() datatypes.Stack[int]
}

pub fn unused(s Source) int {
	return s.get().len()
}
