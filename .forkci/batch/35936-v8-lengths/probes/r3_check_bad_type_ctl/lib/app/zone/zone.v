module zone

import lib.zone as low

pub fn next() int {
	x := low.number()
	return 'a${x}'
}
