module zone

import lib.zone as low

pub fn next() int {
	return low.hidden() + 1
}
