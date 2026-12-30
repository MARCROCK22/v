module holder

import draw.zone

pub struct Rows {
pub:
	plain [int(zone.Side.left)]int
}

pub fn cells() [int(zone.Side.left)]int {
	return Rows{}.plain
}
