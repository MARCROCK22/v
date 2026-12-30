module zone

import lib.zone

pub const limit = 7

pub enum Level {
	low  = 3
	high = 9
}

pub struct Own {
pub mut:
	data [zone.limit]u8
}

pub fn total() int {
	return zone.limit + 1
}
