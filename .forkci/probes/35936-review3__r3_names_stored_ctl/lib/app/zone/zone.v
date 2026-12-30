module zone

import lib.zone as low

pub struct Shared {
pub:
	m int = 1
}

pub struct Failed {
	Error
}

pub fn (f Failed) msg() string {
	return 'failed'
}

pub type Any = Shared | int

pub fn fail() !int {
	if low.number() == 2 {
		return Failed{}
	}
	return 1
}
