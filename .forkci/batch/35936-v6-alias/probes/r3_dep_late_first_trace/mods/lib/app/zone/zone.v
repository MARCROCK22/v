module zone

import lib.zone

pub fn next() int {
	return zone.number() + 1
}
