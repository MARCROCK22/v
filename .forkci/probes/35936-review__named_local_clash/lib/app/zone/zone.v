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

pub fn f(zone Pt) int {
	return zone.limit + zone.id
}

pub fn g() int {
	mut zone := Pt{1, 2}
	zone.limit++
	return zone.limit + limit
}
