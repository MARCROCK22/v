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

pub fn sizes() string {
	a := [int(Level.high)]int{}
	b := [int(outer.Level.high)]int{}
	return '${a.len} ${b.len}'
}

pub struct Own {
pub:
	a [int(Level.high)]u8
	b [int(outer.Level.high)]u8
}
