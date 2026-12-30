module zone

import lib.zone

pub struct Shared {
pub mut:
	m f64
}

pub fn next() int {
	return zone.number() + 1
}
