module zone

import lib.other as zone

pub const limit = 7

pub fn next() int {
	return zone.number() + 1
}
