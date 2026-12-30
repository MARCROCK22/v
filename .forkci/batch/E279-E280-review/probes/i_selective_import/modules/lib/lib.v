module lib

import datatypes { Stack }

pub fn used() int {
	return 1
}

pub interface Source {
	get() Stack[int]
}

pub fn unused(s Source) int {
	return s.get().len()
}
