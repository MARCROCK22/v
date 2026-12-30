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

pub fn sizes() string {
	a := [int(Level.high)]int{}
	b := [int(zone.Level.high)]int{}
	return '${a.len} ${b.len}'
}

pub struct Own {
pub:
	a [int(Level.high)]u8
	b [int(zone.Level.high)]u8
}
