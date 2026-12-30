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

pub interface Named {
	name() string
mut:
	pair Pair
}

pub fn (l Level) str() string {
	return 'low level'
}
