module zone

import lib.zone

pub fn zone() int {
	return 4
}

pub fn next() int {
	return zone() + 1
}

pub fn low_number() int {
	return zone.number()
}
