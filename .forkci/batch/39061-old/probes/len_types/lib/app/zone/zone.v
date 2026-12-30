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

pub type Far = [zone.limit]u8
pub type Own = [limit]u8
pub type Either = [zone.limit]int | string

pub fn either() Either {
	return Either([zone.limit]int{})
}

pub interface Filler {
	fill(x [zone.limit]int) int
}

pub struct Fill {}

pub fn (f Fill) fill(x [zone.limit]int) int {
	return x.len
}

pub fn use(f Filler) int {
	return f.fill([zone.limit]int{})
}
