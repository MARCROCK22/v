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

pub type Far = [outer.limit]u8
pub type Own = [limit]u8
pub type Either = [outer.limit]int | string

pub fn either() Either {
	return Either([outer.limit]int{})
}

pub interface Filler {
	fill(x [outer.limit]int) int
}

pub struct Fill {}

pub fn (f Fill) fill(x [outer.limit]int) int {
	return x.len
}

pub fn use(f Filler) int {
	return f.fill([outer.limit]int{})
}
