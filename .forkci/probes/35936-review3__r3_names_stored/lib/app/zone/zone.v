module zone

import lib.zone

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
	if zone.number() == 2 {
		return Failed{}
	}
	return 1
}
