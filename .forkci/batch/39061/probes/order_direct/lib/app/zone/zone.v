module zone

import lib.zone

pub struct Item {
pub mut:
	b int
}

pub fn low() zone.Item {
	return zone.make()
}
