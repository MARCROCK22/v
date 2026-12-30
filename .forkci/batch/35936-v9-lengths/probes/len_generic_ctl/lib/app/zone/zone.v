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

pub struct Slot[T] {
pub mut:
	data [outer.limit]T
}

pub fn slot[T](x T) Slot[T] {
	mut s := Slot[T]{}
	s.data[4] = x
	return s
}

pub fn count[T](x T) int {
	a := [outer.limit]T{}
	return a.len + limit
}
