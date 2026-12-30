module zone

import lib.zone

pub fn next() int {
	x := zone.number()
	return 'a${x}'
}
