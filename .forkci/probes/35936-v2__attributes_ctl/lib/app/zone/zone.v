module zone

import lib.zone as outer

pub const limit = 7
pub const twice = outer.limit * 2
pub const narrow = u8(outer.limit) + 1
pub const wide = sizeof(outer.Pair) + 1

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
pub fn both(p outer.Pair, q Pair) int {
	return int(p.b) + int(q.c)
}

pub fn make() outer.Pair {
	return outer.Pair{1, 2}
}
