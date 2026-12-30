module zone

import lib.zone as low

pub struct OwnOnly {
	n int = 6
}

pub fn next() int {
	return zone.OwnOnly{}.n + low.number()
}
