module lib

import base

pub fn used() int {
	return 1
}

pub interface Source {
	size() int
	put(b ...base.Box[int]) int
}

pub fn unused(s Source) int {
	return s.size()
}
