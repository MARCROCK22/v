module lib

import base

pub fn used() int {
	return 1
}

pub fn unused(b ...[]base.Box[int]) int {
	return b[0][0].value
}
