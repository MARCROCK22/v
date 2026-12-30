module lib

import base

pub fn used() int {
	return 1
}

pub interface Source {
	base.Base
	size() int
}

pub fn unused(s Source) int {
	return s.get().value
}
