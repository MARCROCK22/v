module holder

import draw.zone

pub struct Rows {
pub:
	plain [zone.limit]int
}

pub fn cells() [zone.limit]int {
	return Rows{}.plain
}
