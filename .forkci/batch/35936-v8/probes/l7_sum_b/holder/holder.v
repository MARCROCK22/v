module holder

import draw.zone

pub struct Rows {
pub:
	plain [2 * zone.limit - 3]int
}

pub fn cells() [2 * zone.limit - 3]int {
	return Rows{}.plain
}
