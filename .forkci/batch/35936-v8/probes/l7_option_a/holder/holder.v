module holder

import maps.zone

pub struct Rows {
pub:
	plain [zone.limit]int
}

pub fn maybe() ?[zone.limit]int {
	return Rows{}.plain
}

pub fn result() ![zone.limit]int {
	return Rows{}.plain
}
