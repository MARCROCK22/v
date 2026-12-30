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

pub fn own(x [limit]int) int {
	return x.len
}

pub fn far(x [outer.limit]int) [outer.limit]int {
	mut r := [outer.limit]int{}
	r[0] = x[4] + limit
	return r
}

pub struct Tool {
pub:
	n int
}

pub fn (t Tool) method(x [outer.limit]int) int {
	return t.n + x.len
}

pub fn maybe(ok bool) ?[outer.limit]int {
	if !ok {
		return none
	}
	return [outer.limit]int{init: 3}
}
