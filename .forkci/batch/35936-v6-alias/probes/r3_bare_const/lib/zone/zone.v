module zone

import zone

const own_only = 8

pub fn next() int {
	return zone.own_only + zone.number()
}
