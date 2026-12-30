module zone

import lib.zone as low

const own_only = 8

pub fn next() int {
	return zone.own_only + low.number()
}
