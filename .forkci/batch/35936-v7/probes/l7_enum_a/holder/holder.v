module holder

import maps.zone

pub struct Rows {
pub:
	plain [int(zone.Size.big)]int
}

pub fn cells() [int(zone.Size.big)]int {
	return Rows{}.plain
}
