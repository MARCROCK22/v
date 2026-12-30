module zone

import lib.zone

pub const limit = 7
pub const twice = zone.limit * 2
pub const narrow = u8(zone.limit) + 1
pub const wide = sizeof(zone.Pair) + 1

pub enum Level {
	low  = 3
	high = 9
}

pub struct Pair {
pub mut:
	a u8
	b u8
	c u8
}

@[inline]
pub fn both(p zone.Pair, q Pair) int {
	return int(p.b) + int(q.c)
}

pub fn make() zone.Pair {
	return zone.Pair{1, 2}
}
