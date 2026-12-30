module zone

import lib.zone

pub const limit = 77

pub fn total() int {
	return zone.number()
}

pub struct Pt {
pub mut:
	limit int
	id    int
}

pub const zone = Pt{40, 2}

pub fn h() int {
	return zone.limit + zone.id
}
