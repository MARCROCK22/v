module zone

import zone

enum OwnOnly {
	a = 6
}

pub fn next() int {
	return int(zone.OwnOnly.a) + zone.number()
}
