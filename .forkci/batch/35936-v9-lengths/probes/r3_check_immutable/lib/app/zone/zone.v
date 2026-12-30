module zone

import lib.zone

pub fn next() int {
	x := zone.number()
	x = x + 1
	return x
}
