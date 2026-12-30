module zone

import lib.zone as low

pub fn next() int {
	x := low.number()
	x = x + 1
	return x
}
