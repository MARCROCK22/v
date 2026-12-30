module holder

import maps.zone

pub struct Rows {
pub:
	plain [zone.limit]int
}

pub fn cells() [zone.limit]int {
	return Rows{}.plain
}
