module zone

import zone

pub const limit = 7

pub struct Pair {
pub mut:
	a u8
	b u8
	c u8
}

pub struct Own {
pub:
	n   int = zone.limit
	far [zone.limit]u8
}

pub fn inner() zone.Pair {
	return zone.Pair{1, 2}
}
