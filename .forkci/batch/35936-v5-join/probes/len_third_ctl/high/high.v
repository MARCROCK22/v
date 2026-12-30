module high

import lib.app.zone

pub struct Held {
pub mut:
	data [zone.limit]u8
}

pub fn size() int {
	return [zone.limit]int{}.len
}
