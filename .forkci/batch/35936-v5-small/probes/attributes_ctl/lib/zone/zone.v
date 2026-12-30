module zone

pub const limit = 5

pub enum Level {
	low  = 2
	high = 4
}

pub struct Pair {
pub mut:
	a u8
	b u8
}

@[deprecated: 'use zone.limit']
pub fn old() int {
	return 1
}
