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

pub const base = 30

pub enum Mix {
	a = zone.base
	b
	c = zone.base + base
	d = int(zone.Level.high) + 60
}

pub fn names() string {
	mut s := ''
	$for v in Mix.values {
		s += '${v.name}=${int(v.value)} '
	}
	return s.trim_space()
}
