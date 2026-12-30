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

pub const base = 30

pub enum Mix {
	a = outer.base
	b
	c = outer.base + base
	d = int(outer.Level.high) + 60
}

pub fn names() string {
	mut s := ''
	$for v in Mix.values {
		s += '${v.name}=${int(v.value)} '
	}
	return s.trim_space()
}
