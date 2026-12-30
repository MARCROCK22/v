module zone

import lib.zone

pub struct Shared {}

pub fn next() int {
	return zone.number() + 1
}
