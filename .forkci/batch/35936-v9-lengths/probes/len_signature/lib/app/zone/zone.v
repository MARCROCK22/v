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

pub fn own(x [limit]int) int {
	return x.len
}

pub fn far(x [zone.limit]int) [zone.limit]int {
	mut r := [zone.limit]int{}
	r[0] = x[4] + limit
	return r
}

pub struct Tool {
pub:
	n int
}

pub fn (t Tool) method(x [zone.limit]int) int {
	return t.n + x.len
}

pub fn maybe(ok bool) ?[zone.limit]int {
	if !ok {
		return none
	}
	return [zone.limit]int{init: 3}
}
