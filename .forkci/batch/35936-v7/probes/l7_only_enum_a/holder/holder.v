module holder

import maps.zone

pub struct Rows {
pub:
	plain [int(zone.Side.left)]int
}

pub fn cells() [int(zone.Side.left)]int {
	return Rows{}.plain
}
