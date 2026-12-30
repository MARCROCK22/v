module lib

import datatypes

pub fn used() int {
	return 1
}

pub fn unused() datatypes.Stack[int] {
	mut s := datatypes.Stack[int]{}
	s.push(3)
	return s
}
