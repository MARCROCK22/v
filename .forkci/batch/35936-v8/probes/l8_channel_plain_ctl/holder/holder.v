module holder

import maps.zone

pub fn show() string {
	c := chan [zone.limit]u8{}
	return '${typeof(c).name}'
}
